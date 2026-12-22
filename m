Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797910663;
	b=uhK+rr/9765zv9UDEEtYaR98CiC2qLCC+l/xDmt17bfluGWDT+QLZVyVK+WQBZUmM2Ap
	 BOcGVsWp608m9LDyJWGZOJ2LKItGsfNlMQkaPlI1cMCJIZ8byKF6yDHpJKKN/qOg5YFz0
	 rOsG1NLEs/+oZ784qSbV45Mlrdf2ewohsyz5HAib0iCj3cTfP1wUHP6wj2vgxKcYVEIOM
	 pg0VZ5JcXH7SSb77fe0aG6p+BI75jlnFYh4ODeNkxXljHIXsHuuJg42SVSw779k7T1WUT
	 sXwFUEuejUr3B1MyW6BRwUwpTV0QOKhu9ICx2eHcHxXz1M2v8c7VTdatgfGfpakDxPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797910663;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=3si1GGoECamVsCQPmmWIETUazsr0FtpxA7VwTLE+d5Y=;
	b=lTE8AHAGh/ya6ENVEF+rNFslWE2xfkj6YpzvPOCku4gBxFHPf6D61ZcOU0ymqM1/qjhZ
	 a6bVT9Deh4T6QkRJqYKeP9Te51cntNNaHWhNI+31n70hBGhjG5KN+I6vXeRfCnQwL0S9t
	 XtWhOSBgru6aFUApYYtzJ4cbS+X1b4jz+62riy5rI5QCR05V7RwLw4Y2Uo/mSAg0TWgS/
	 HDmJ8os5USqPTsKfO7lqCPCUkegEQULuwxAZpclnUcoaZHU3oTy9wHBxB11vrDasHQLxJ
	 9jtqM4fV6gZnhtctR+M0wWhiw57je7VQ8YNCu8ZOkAA6MlkaF6mLj+zjwzg4TIIkBQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=R3BC32Zd;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57A03606A31A
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 03:37:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57A03606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=R3BC32Zd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=3si1GGoECamVsCQPmmWIETUazsr0FtpxA7VwTLE+d5Y=;
	b=R3BC32ZdMaMSevwXbewGp2TgnLFAslTZr2SI5jjd9sdecKTxDKZTayp3Iad41W
	R8FdqBtYx7WP6A9u7SDkjyxPZeilmGrZ7OZLdEMB9iUqhf75q32DNVEMTtk7rqln
	Hqtk1arW3W2l/JPIsSgcmm4+lef7yIj4MZVNTX8zmPgjM=
Received: from [IPV6:2409:8951:626:808:ead6:bd66:a055:697d] (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD3v+l98ClruBKEPw--.7672S2;
	Tue, 22 Dec 2026 11:37:33 +0800 (CST)
Message-ID: <59e78c8e-57fe-403a-935f-16fb43e5737f@163.com>
Date: Tue, 22 Dec 2026 11:37:32 +0800
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 4/5] ntfs: do not end readdir early when the next entry
 was deleted
To: ernest.borowski.git@proton.me, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev
References: <20261221-ntfs-metadata-folio-nofs-v5-0-208eacbbb9fa@proton.me>
 <20261221-ntfs-metadata-folio-nofs-v5-4-208eacbbb9fa@proton.me>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261221-ntfs-metadata-folio-nofs-v5-4-208eacbbb9fa@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3v+l98ClruBKEPw--.7672S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cw4UGryrAr43Aw1rCw43trb_yoW5JrWrpr
	ZrGF95KaykKr17AFna9Fs0vF1ruwn7KrWUCr1Uurn3Gwnavw1xKFy8tF10vFy09FWrZ3yY
	qF4jyrW5C3WUZrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRia9hUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6h2AS2sp8H3DWQAA3p



在 2026/12/22 03:51, Ernest Borowski via B4 Relay 写道:
> From: Ernest Borowski <ernest.borowski.git@proton.me>
> 
> When the user buffer is full, ntfs_readdir() saves the key of the next
> entry for the next call. If that entry is deleted in between, the lookup
> returns -ENOENT, which ntfs_readdir() takes for the end
> of the directory. In a test with 3002 names, getdents64() returned only
> 17 of them.
> 
> On -ENOENT, ntfs_index_lookup() leaves the context at the entry after
> the missing key, or at the end of an index block. Continue from there.
> ntfs_index_next() needs the position of that entry in parent_pos,
> so record it in ntfs_ie_lookup().
> 
> Fixes: 0a8ac0c1fa0b ("ntfs: update directory operations")
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
> ---
>   fs/ntfs/dir.c   | 15 ++++++++++++++-
>   fs/ntfs/index.c |  1 +
>   2 files changed, 15 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/ntfs/dir.c b/fs/ntfs/dir.c
> index 50e0c670039..76a3d40bb8f 100644
> --- a/fs/ntfs/dir.c
> +++ b/fs/ntfs/dir.c
> @@ -833,8 +833,21 @@ static int ntfs_readdir(struct file *file, struct dir_context *actor)
>   		err = ntfs_index_lookup(private->key,
>   					le16_to_cpu(private->key_length),
>   					ictx);
> -		if (!err) {
> +		if (!err || err == -ENOENT) {
>   			next = ictx->entry;
> +			/*
> +			 * If the entry was deleted after the previous call,
> +			 * this is the one that followed it, or the end of
> +			 * an index block.
> +			 */
> +			if (next->flags & INDEX_ENTRY_END) {
> +				next = ntfs_index_next(next, ictx);
> +				if (IS_ERR_OR_NULL(next)) {
> +					err = next ? PTR_ERR(next) : -ENOENT;
> +					goto out;
> +				}
> +			}
> +			err = 0;
>   			/*
>   			 * Update ie_pos with private->curr_pos
>   			 * to make next d_off of dirent correct.
> diff --git a/fs/ntfs/index.c b/fs/ntfs/index.c
> index f80cd42ed0d..b951d8db6d6 100644
> --- a/fs/ntfs/index.c
> +++ b/fs/ntfs/index.c
> @@ -788,6 +788,7 @@ static int ntfs_ie_lookup(const void *key, const u32 key_len,
>   	if (!(ie->flags & INDEX_ENTRY_NODE)) {
>   		ntfs_debug("Index entry wasn't found.\n");
>   		*ie_out = ie;
> +		icx->parent_pos[icx->pindex] = item;
>   		return -ENOENT;
>   	}
>   
> 

Looks good to me, thanks.

Tested with a directory of 20000 files: after deleting the entry that
readdir was to continue from, 40 times over, getdents64() returns every
remaining name; without this patch the listing ends after 18 entries.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Tested-by: Baolin Liu <liubaolin@kylinos.cn>

