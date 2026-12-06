Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796561919;
	b=lL0uSClxeKyJ6CxXmD91XmOBZYZ0U283O5mL5OpA3xOShiJU1yi89bh0REVtZMVZ1cWE
	 hPt9aH6Zm33QWIjrK3CLvtQimfihT+/QwHAf4WvfJ33g61A1RK+8tGkYSlPcJtfYpbgJ7
	 b48I4HJuZIBe5rGIk4grqZ6iUYDQW5vtfpUsTmx32pmZYqFX6GTXbocwwxHb0hMewGzGL
	 LhBXM6N0fuD5xNMcsnZuvnxEeojGhqqYsHEJZVvL2Dk9FgDhRHmdYO7rcVNIILhGWuq7g
	 P3/MbE5XJB2HkUK0JXMe79rhhyevhpkjmwhPxQS8SG56Uq6bHOZwhP/Bev+1Be6HGjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796561919;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=865Mi0+uKGVkpeRx1oQ54Nn2I3BMqrQU2svrRDAT3KM=;
	b=5RjRdeZyO9EMGfJ0pDuhjrlajbtmsODQ3T1musdmfseY9D26+SXol2T32Uc86HfMFXc+
	 HcyyNoedEbnBowHQmzZaw96YIp7BmmMjsDjSyiG77ZXWPLZ/4GPGbZnerPNBqyL2e/byJ
	 87Ibt342Bz4FuujwfRcVGJ4wx0+00t+6ggBcbRy7jHf465PqRIvZ3l3GPFODV3G9z20vQ
	 978kTHHNEQO1qS3mtMFREYaxMKoC3X/PDjk+dNOTmaDWGLTlIjNGP21ETRgBUXWkYDzcn
	 PeUQ8/34x+ojoirQV3A/84lPd4t3jo8Cucn8dNUc68pIW9uw1zkX2hG/1+nnQfwsS2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=iRiNyA3U;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1EAD606A337
	for <ntfs@lists.linux.dev>; Sun,  6 Dec 2026 12:58:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1EAD606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=iRiNyA3U
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=865Mi0+uKGVkpeRx1oQ54Nn2I3BMqrQU2svrRDAT3KM=;
	b=iRiNyA3U1avyBDJk/o9kn0hwXaiRXjGbC95ct3YafPIvDu0Z8W2fl7r0qXHn/L
	npRIGEp1n445YmanyuaQR4I07MtMuwMwLjL469lMMWjM+Yvc4xsLfzEerds0bJYh
	9d+nvTqaPO8w6KQYwWMpUGNVbQ1TpaLJtW7bCNjFLKsCo=
Message-ID: <cfec1a84-773b-4c7c-801a-00904a34ba25@163.com>
Date: Sun, 6 Dec 2026 20:58:20 +0800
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
Subject: Re: [PATCH v2] ntfs: reject update sequence arrays ending at the
 record boundary
To: Kyuwon Cho <kyuwon.cho@skku.edu>, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev
References: <179653694340.214440.17561939068271018302@skku.edu>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <179653694340.214440.17561939068271018302@skku.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDn_8LsWxVrXnALNw--.48667S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Ar4xKF4DtFW3AF4xZF18Zrb_yoW5Jr48pr
	Z8CF1Skrs3trsrCwsrtw1UZFy8Zw1fJ3Wagr4DJw18uFnYvr1vvr40gr1UWF1ftFZ5Jr10
	qrs29FZ2ya4YvFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UjksgUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6Q4y-GsVW+4pYwAA3o



在 2026/12/6 16:03, Kyuwon Cho 写道:
> post_read_mst_fixup() and pre_write_mst_fixup() decrement usa_count, then
> accept an update sequence array whose last element ends exactly at the
> record boundary. Their loops advance the USA pointer before each access, so
> the final read or write starts at the first byte beyond the record.
> 
> Reject the equality case in both paths so every update sequence entry
> starts within the record.
> 
> Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
> Suggested-by: Baolin Liu <liubaolin12138@163.com>
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> ---
> Changes in v2:
> - Apply the equality-case bound to pre_write_mst_fixup() too and add
>    write-side coverage, as suggested by Baolin Liu.
> 
> The write-side test passes a 1024-byte record with usa_ofs 1020 and
> usa_count 3 to pre_write_mst_fixup().  The unpatched kernel reports a
> KASAN out-of-bounds access; the patched kernel returns -EINVAL cleanly.
> 
> v1: https://lore.kernel.org/all/179634588249.811561.2216961267966619066@skku.edu/
> Review reply: https://lore.kernel.org/all/179643157806.1720723.17881170362290712561@skku.edu/
> 
> The issue was found by an LLM-guided test generator that we are
> developing as a research prototype.
> 
> A reproducer is available on request.
> 
>   fs/ntfs/mst.c | 4 ++--
>   1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/fs/ntfs/mst.c b/fs/ntfs/mst.c
> index cc6363413449..64a671ea3bbc 100644
> --- a/fs/ntfs/mst.c
> +++ b/fs/ntfs/mst.c
> @@ -37,7 +37,7 @@ int post_read_mst_fixup(struct ntfs_record *b, const u32 size)
>   	usa_count = le16_to_cpu(b->usa_count) - 1;
>   	/* Size and alignment checks. */
>   	if (size & (NTFS_BLOCK_SIZE - 1) || usa_ofs & 1	||
> -	    usa_ofs + (usa_count * 2) > size ||
> +	    usa_ofs + (usa_count * 2) >= size ||
>   	    (size >> NTFS_BLOCK_SIZE_BITS) != usa_count)
>   		return 0;
>   	/* Position of usn in update sequence array. */
> @@ -128,7 +128,7 @@ int pre_write_mst_fixup(struct ntfs_record *b, const u32 size)
>   	usa_count = le16_to_cpu(b->usa_count) - 1;
>   	/* Size and alignment checks. */
>   	if (size & (NTFS_BLOCK_SIZE - 1) || usa_ofs & 1	||
> -	    usa_ofs + (usa_count * 2) > size ||
> +	    usa_ofs + (usa_count * 2) >= size ||
>   	    (size >> NTFS_BLOCK_SIZE_BITS) != usa_count)
>   		return -EINVAL;
>   	/* Position of usn in update sequence array. */


Looks good to me.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>

