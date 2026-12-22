Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797920251;
	b=qNynHV0sWqVPJ1Mjp94JRZljbt/Qq1xIgs3o16uwi7LL4C4UwnuagnUU57z6zHuyruO5
	 4esDq6HBvN6cWNaXjYnd3bfgkkWFwqzJYtwdOlZRbn1TTJ4O4h0qMmS11BtENLen5KvVg
	 Wklvh3U/tevPKknoEN/WCsj5eHyB2y9hHOMkV4mkzasVY0wGE/xEOU7u+DvI1CRnznRgZ
	 VJv8+YecGMO3cPrd/0MzqJElTTqDDrvLyYUoA3Tg/odV9Zh4KMQTwSTS5OWQsC5Iv7bSL
	 mF++c7nRxa+TZooL9KZyfxMTXYmJVDS7AL+0DlrLWhdPGNK5lDODlZ3lBbLfLci4RdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797920251;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=/fysrfpiPl9KY1lmAez+88LQdJXgp37EWMcMAknx7oM=;
	b=GciZrdpoD2dk8P9FxNAO8U3DVs4t97p9u0TJCBs3mCIYEdQD+r6egjj//oQt+oosf5SP
	 pnvu6rBL4crJlulhbpVpr3+fVzACl3f0zcfsZIyTOSJeV9vL5WAz0lF92ycEaIktvomKb
	 PVpYZ1qIxWIzFzdbcecl09iO4bXaS1X8hkpqJCjlgP15Gx/8gYBI3OcODLgwZxBJTAXOE
	 jCLs13twpAJouHoa4FWwcmyRN1ivLI/taEHkVSCAz64gOJXSL1W/h0oJtjGRwTIlr4Cw9
	 vSzTPaE7rrsA81bTn9UCzT615tUOdh13UIYrWOGrYcPeCAJyyqkQMQF44SFRch/r4fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ft9V242q;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D619606A31A
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 06:17:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D619606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ft9V242q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=/fysrfpiPl9KY1lmAez+88LQdJXgp37EWMcMAknx7oM=;
	b=Ft9V242qMerkhUxcKH5lGGaxMSDEAuFiWH7RKWfqOshxVZAsgquH9j0FY7W7we
	i7J9JLYoAg0sKfLAcRfy42m3fPo6UvTsWk96tg8YMcgmTWBf1Taa5M/IOp3C3R03
	AbVSMZyaXsp/PpfDWJIugHFvJAAhnAR5q0cLGedXl8S/U=
Received: from [IPV6:2409:8951:626:808:ead6:bd66:a055:697d] (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgDXHyLuFSprykTtMQ--.8609S2;
	Tue, 22 Dec 2026 14:17:18 +0800 (CST)
Message-ID: <6987008f-2917-408c-b656-68bc5b1c4cc4@163.com>
Date: Tue, 22 Dec 2026 14:17:18 +0800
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
X-CM-TRANSID:PSgvCgDXHyLuFSprykTtMQ--.8609S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGFW3urWkuF4UGrWrCrykZrb_yoW5Zr4rp3
	9xKF95t3ykGryxAFna9F4UZF1ruwn2grWUCr1UGrn3J3saqr1xKFyIyr10vryI9rWru390
	qF4YyrWDC3WDZrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UjYLPUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6g7lsGsqFe54DQAA3+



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

Hi Ernest,
    Thanks for the patch.
    This is right for a sorted index, but it changes what a damaged one 
does.
    When the saved key is at the wrong place in the index, the lookup
returns -ENOENT although the entry is still there, and continuing from
the next entry starts the listing over.  I have a directory with three
one-character files whose index entries are b, c, a on disk.  With a
56-byte getdents64() buffer, the kernel without the series returns
". ..", "b c" and then ends; with patches 1 to 4 it returns ". ..",
"b c", and then "b c" again on every call, without end: the key of a is
saved, a is not found, b follows, and a does not fit once more.

    I only get there with a hand-made index; the deleted-entry case
itself works here, with 20000 files and the whole series.  The check you
added to patch 5 in v5 covers the point where the kernel buffer is full.
Doing the same comparison where the key is saved for a full user buffer
ends the listing in this case too; I describe that under patch 5.
    What do you think? Looking forward to your opinion.

Thanks,
Baolin.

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

