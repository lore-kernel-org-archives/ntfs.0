Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797046449;
	b=QUgDItGD24B/SXtrR/dQm7gUKCYUQ0ff7oFQSMigfZArb3J5758fLU/3ecZnhSlh3iq/
	 +kiTsbqo2/1OEy/BHVlWZTDDwylIIEr00qSy3UTUR09wCK42rydPYVfcedt1Iv+ZyQYhA
	 PfdRSfMqBx32oitRL48pL6CZkhnNesIHLycC+P0ejFYx/xiZ27wGrAIy6cFzbFyxXKmmg
	 56Po3P3THAMDPENDQE18iEttveufwW4rRGewjIK860K42KZ9ZI2nvjHRuDWcJ5iVphCC9
	 GwPcG0TeWNLKVAs4nHJC9k2Yi91QD4fxFiWVQ2cQsA98u+Y8rxXcsY7FaencPpFUQOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797046449;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=SHlY9euC2gluyyMtNCVOlXVwH4Ezg7xqfmPhU1qgf3k=;
	b=pykUPZzWbP3WfPdXE74lIwKS6DD29/87ms/F/2rccU0czOOoypkfcnTFtdOicy32AeZN
	 cK2rxsip5tVHsidmXIpMbhjbjRdZt35LztkAJ5n26Ln6dAC3eqViaG6QHcP1WWsLWZNQG
	 z1cMMMd+ZPBTjYOlLJ3ykHvejOvnBWq/RICLRZk9r5bHK7MOwo6JQpe8nWZEkrtPH1fWe
	 6e//8ZG1k+k7WaA0SI1UKhjV3pPyqDw3al3LJKSezcN8asjdxOA/Qi0gNao8nqo0nQAN6
	 AxeZxhirh3SDMYNxCGfnHWzoEn8Fj3Qxo1xtIzeAaO5IGOKkJajNzrr4CuV3WOwoOYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=m2WF21Wu;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DE86606A31A
	for <ntfs@lists.linux.dev>; Sat, 12 Dec 2026 03:34:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DE86606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=m2WF21Wu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=SHlY9euC2gluyyMtNCVOlXVwH4Ezg7xqfmPhU1qgf3k=;
	b=m2WF21WucK0qNXFhTBkTA9TorxrpqJQq0vgTdjysAQLE0NIau5lntrIQ7C3rJY
	VyaoZ7sK/Qt3ecVl9oCIc0Z5YmUJKc9OAEnpUPPQDNBu9okG8Je2T3UscECJ2r7f
	hpKhUoNe2K7E1Uk3kIeIWP9W88LIH2reJ0Uw0WmupDdzo=
Received: from [IPV6:2409:8900:1a93:1297:e020:1c88:87f9:8bec] (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3_yiGwBxr9lS9OA--.60816S2;
	Sat, 12 Dec 2026 11:33:27 +0800 (CST)
Message-ID: <202af9ab-3db7-47c7-962a-f6887b5222aa@163.com>
Date: Sat, 12 Dec 2026 11:33:26 +0800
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
Subject: Re: [PATCH] ntfs: unmap the temporary MFT record before retrying
 extent lookup
To: Namjae Jeon <linkinjeon@kernel.org>, hyc.lee@gmail.com
Cc: liubaolin@kylinos.cn, ntfs@lists.linux.dev
References: <20261212015255.44306-1-linkinjeon@kernel.org>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261212015255.44306-1-linkinjeon@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3_yiGwBxr9lS9OA--.60816S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Wr47Kr1fArWrAw48Ww4kZwb_yoWDuFg_GF
	92yF10ganxJrnava4vkr1Iqrsakry8KFyrtw4YyF42v3yqyan8AFykAw45Ja1Dur4qyrWU
	JF4DGF1Yvr1S9jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUU8u45UUUUU==
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6gg0-mscwIg7PQAA3R



在 2026/12/12 09:52, Namjae Jeon 写道:
> If another task attaches the extent first, map_extent_mft_record()
> discards the temporary inode without dropping its mapping reference,
> triggering WARN_ON() in ntfs_destroy_extent_inode().
> 
> Unmap the record before freeing the inode and reset ni to NULL
> before retrying the lookup.
> 
> Fixes: 115380f9a2f9 ("ntfs: update mft operations")
> Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
> ---
>   fs/ntfs/mft.c | 2 ++
>   1 file changed, 2 insertions(+)
> 
> diff --git a/fs/ntfs/mft.c b/fs/ntfs/mft.c
> index 662151ef46b7..c998fc1d1e9a 100644
> --- a/fs/ntfs/mft.c
> +++ b/fs/ntfs/mft.c
> @@ -355,7 +355,9 @@ struct mft_record *map_extent_mft_record(struct ntfs_inode *base_ni, u64 mref,
>   	for (i = 0; i < base_ni->nr_extents; i++) {
>   		if (mft_no == extent_nis[i]->mft_no) {
>   			mutex_unlock(&base_ni->extent_lock);
> +			unmap_mft_record(ni);
>   			ntfs_clear_extent_inode(ni);
> +			ni = NULL;
>   			goto retry;
>   		}
>   	}


Looks good to me.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>

