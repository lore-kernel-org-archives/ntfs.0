Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896265;
	b=g9pyu/Zc/FAGXE8wt//TG0cO0B4WVV2jmyUqTKL0q7oT9OSSLpkchtJcPlQrAVlKI2Bk
	 x9JPUJFs7ny5fqev5rrr6EDei0wuVmHNyMgI03cUKKWsgEPS1eQw3Wg6UQJ6kDYbKal3H
	 pI50yAIzv7BoAiUM2xVsO4y2VSvXT6j4oZs+MGd40pYMce3abvYqFQebzc+hKsJd47ZER
	 XsEMDhTNE2AAN5QllLt9BGUVJf7pd59xmZ7uV1Qh+M6kh1wf4j6jxkT2mSHEpWR2wwimy
	 MikLZLqU9FVxctMSCFz25RzF/JzejP6P0TcoTYcfo49b4BfTUh7+L/7Wt8IL42sHgXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896265;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=ysi6eOSpG0yhsT3RAvv91xL3qlw2leExdcg6DAzOc9Q=;
	b=vwmK82gMxtiC9lyxdW2xjwXnZOVfuHDajLrsfuJbWjYntDwAUcfO2z+uSpVsYMq8ffYL
	 MxyYnu8YsQWQRALU81WOKKtgX+iqNdsXUfoteEIWT8nhEKIgJC6XvdnMZpCAvs7+cx+qU
	 FwFWfNICmY/JmicPJlJznm8QE7Qup6JHrhK+9s0YOpdzPEE9cpnk2RZwlftbJA3ddKEQy
	 F/R0620LxRACL/7b006wQqnhYzYnhjiaG/3d1ST42nxZXCp10uafjhhFthdJ7iAx/Fhye
	 vAbauXuPQKsQwkN0AhiBF4HitBVEmY7FseVbV25y/KzrpRGTo51U7omPuRL8V/byJtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=eGVMwWWG;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73C8C606A31A
	for <ntfs@lists.linux.dev>; Thu, 10 Dec 2026 09:51:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73C8C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=eGVMwWWG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=ysi6eOSpG0yhsT3RAvv91xL3qlw2leExdcg6DAzOc9Q=;
	b=eGVMwWWGHsK+UGra8cuKXG7ZX0+ubidoD7wiINCiRxjb1hoHzFRGFJ2IUTAVRC
	eeZ7pf0TTd497NTmU7P9R1x2lZP+EJVC/ItI9DXbsFVES3omAKm5PS+eARjbXo5V
	oAZTTL+SeZThUEIIBx7XEY5p85X9Flu5ymwvQHkxgM5Cs=
Received: from [IPV6:2409:8900:1a97:b353:97a9:b93e:fd44:f2e] (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3v_DzdRpr258qOw--.64915S2;
	Thu, 10 Dec 2026 17:50:45 +0800 (CST)
Message-ID: <7416bc8f-e5e1-46d4-9bd8-e38e7c3ca474@163.com>
Date: Thu, 10 Dec 2026 17:50:43 +0800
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
Subject: Re: [PATCH] ntfs: reject update sequence arrays that overlap the
 record header
To: Kyuwon Cho <kyuwon.cho@skku.edu>, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev
References: <179687267731.2210415.18327390470602548929@skku.edu>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <179687267731.2210415.18327390470602548929@skku.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3v_DzdRpr258qOw--.64915S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZrWkuryfJF4DJF17Zr15twb_yoW5urW8pr
	WYkFn7Grs3tr17CwsrKw15XFWIk3yrJay3Wr4DGw17u3Z5Xr1vgFWUtF1UWr13tFWfGw1v
	qr4IgFZ7JF1YqF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Uj4EiUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6hb7xmsadfbWpAAA3B



在 2026/12/10 16:08, Kyuwon Cho 写道:
> post_read_mst_fixup() and pre_write_mst_fixup() check that usa_ofs is
> aligned and that the update sequence array ends within the record, but
> not that the array starts after the common record header. A record
> whose usa_ofs points into struct ntfs_record is accepted, and the
> update sequence number and the saved sector words are then read from or
> written to its magic, usa_ofs and usa_count fields.
> 
> On the write side, pre_write_mst_fixup() validates usa_ofs and
> usa_count and then overwrites them with the new update sequence number
> and the saved sector words. ntfs_ib_write() then calls
> post_write_mst_fixup(), which reads both fields again without any
> checks. With usa_ofs set to 2, for example, usa_ofs and usa_count are
> replaced with the last words of the first two sectors, and the restore
> loop in post_write_mst_fixup() can write far past the end of the index
> block.
> 
> Reject a usa_ofs that lies inside struct ntfs_record in both functions,
> so that the array can never overlap the header. Records written by NTFS
> place the array after their type-specific header, so valid records are
> unaffected.
> 
> Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
> Suggested-by: Baolin Liu <liubaolin12138@163.com>
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> ---
> This follows Baolin Liu's review of v3 of "ntfs: reject update sequence
> arrays that extend past the record" and applies on top of it in
> ntfs-next.
> 
> Review: https://lore.kernel.org/all/c9e75031-5779-463d-9c76-41f5d6473add@163.com/
> v3: https://lore.kernel.org/all/179679050829.1673912.5214935279609549711@skku.edu/
> 
> Tested with KASAN using a test module that passes 1024-byte records
> with usa_ofs 0, 2, 4 and 6 to the fixup functions. Without this patch,
> pre_write_mst_fixup() accepts them and the following
> post_write_mst_fixup() accesses memory past the record (a KASAN
> slab-out-of-bounds report, then a page fault). With it,
> pre_write_mst_fixup() returns -EINVAL and post_read_mst_fixup() leaves
> the records unchanged, while a valid record still round-trips through
> both paths. A clean NTFS image still mounts read-write, and files
> created on it read back intact after a remount.
> 
>   fs/ntfs/mst.c | 2 ++
>   1 file changed, 2 insertions(+)
> 
> diff --git a/fs/ntfs/mst.c b/fs/ntfs/mst.c
> index 64a671ea3bbc..dfcae1fb2b96 100644
> --- a/fs/ntfs/mst.c
> +++ b/fs/ntfs/mst.c
> @@ -37,6 +37,7 @@ int post_read_mst_fixup(struct ntfs_record *b, const u32 size)
>   	usa_count = le16_to_cpu(b->usa_count) - 1;
>   	/* Size and alignment checks. */
>   	if (size & (NTFS_BLOCK_SIZE - 1) || usa_ofs & 1	||
> +	    usa_ofs < sizeof(struct ntfs_record) ||
>   	    usa_ofs + (usa_count * 2) >= size ||
>   	    (size >> NTFS_BLOCK_SIZE_BITS) != usa_count)
>   		return 0;
> @@ -128,6 +129,7 @@ int pre_write_mst_fixup(struct ntfs_record *b, const u32 size)
>   	usa_count = le16_to_cpu(b->usa_count) - 1;
>   	/* Size and alignment checks. */
>   	if (size & (NTFS_BLOCK_SIZE - 1) || usa_ofs & 1	||
> +	    usa_ofs < sizeof(struct ntfs_record) ||
>   	    usa_ofs + (usa_count * 2) >= size ||
>   	    (size >> NTFS_BLOCK_SIZE_BITS) != usa_count)
>   		return -EINVAL;


Looks good to me.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>

