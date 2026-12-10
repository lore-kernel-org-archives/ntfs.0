Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796870783;
	b=zY0nU1G6XJao4fj9dT/DeYmH7cvH5orID+JvS6PdJUjB6eZbM8NoGoRkYaqJF1aFtzIY
	 NpH0cFVMj6AlD/BNc+BxLbhvsrqBv1zATDsh1cGmaB03wDv9jA6ITLx4xX9K1+sDo0QcL
	 lm1uoa1t90/8FUg9uEn+Tca27PogVuOvSQIkleEDzPFUihBItnPEkxfuqvKjuTVTo5yvN
	 /4I6XSVZuR2dpT7nxGWhOfMO88Cb2vN2UxKP6Kau1417+9EcsxCCpBekkxKAtNCkUTERE
	 QiClrYALYR14xc1v2pMr8mqcPWS7ii5KD7VuOQl0aZkKeNCtrVpDfNjisoXPfXkOnxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870783;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=DukZQMmUXDSz+fLmSgAb51Z1MN/dfviRBoNPqFUtapY=;
	b=d1UDyZ/AJU8X6XHqapwNCk2GqwCvNmGEXGITa6/L3LyDY6usW64Hm7AhLH8d2p74FgBk
	 wf1QDWKvoruQOYpv2/iftupg3V/WFdSn2RphpmO5k1fH/rD7j+6HfCmK9QSC6RrBW0GRX
	 3cKy7+gqfjKvmyqlub/+KaQZJF/xojS1MV6IluIOe+Mn7JtQE+ONomZx6pFaBAh98E37K
	 rfkpQfJGGVHL1t4esKxRBrmtSl2YN2CbwaeR4YrgNfOZC9XgbjWiqg9ydd5CTeaqI6/xj
	 fPOO+uG9rHXMEerCHWfcW11ACoMJl31Q8AhNtR9HpbnI+w2hQRZ7VRMvxebqvNSocjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ux7PXLXx;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57CB5606A32F
	for <ntfs@lists.linux.dev>; Thu, 10 Dec 2026 02:46:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57CB5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ux7PXLXx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=DukZQMmUXDSz+fLmSgAb51Z1MN/dfviRBoNPqFUtapY=;
	b=Ux7PXLXx7tA168TtrGp2CMVsLjoa8tTYCgAj9IC4S1JMfxY98qkKbjCg5gZwDk
	ACMHjgZ7vYOiIqwFU3pKtaeZUMxJrmF5zM2ulCG0y4pxwkz3C783mWfVAAdMlFlE
	jYAnPaSKhUzcuzBVNJtfgX4MYDEBWnQeaPwdJcVYi3Ajs=
Received: from [IPV6:2409:8900:1a97:b353:97a9:b93e:fd44:f2e] (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3f75xEhprDhd3NQ--.28766S2;
	Thu, 10 Dec 2026 10:46:10 +0800 (CST)
Message-ID: <c9e75031-5779-463d-9c76-41f5d6473add@163.com>
Date: Thu, 10 Dec 2026 10:46:09 +0800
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
Subject: Re: [PATCH v3] ntfs: reject update sequence arrays that extend past
 the record
To: Kyuwon Cho <kyuwon.cho@skku.edu>, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev
References: <179679050829.1673912.5214935279609549711@skku.edu>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <179679050829.1673912.5214935279609549711@skku.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3f75xEhprDhd3NQ--.28766S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJF1xtry7AF13CFWxGry8Krg_yoWrJr4xpF
	Z0kFn3Grs7tw17Cws7tw4UAFy8Zw4fJ3Waqrs8Gw18uFn0vr1vvr10gr1UWF13tFZ5Jr1I
	qr4IgFZ2ya45ZFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Uj385UUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6hMCzGsaEnPzgAAA3U



在 2026/12/9 20:52, Kyuwon Cho 写道:
> post_read_mst_fixup() and pre_write_mst_fixup() decrement usa_count, so
> usa_ofs + usa_count * 2 is the offset of the last update sequence entry.
> Both functions accept an array whose last entry starts exactly at the
> record boundary. Their loops advance the USA pointer before each access,
> so the final read or write starts at the first byte beyond the record.
> 
> Reject the equality case in both paths so every update sequence entry
> lies within the record.

Hi Kyuwon,
    v3 looks good to me; my Reviewed-by still stands.
    While reviewing this again, I noticed a separate issue: neither fixup
path checks whether the USA overlaps the common record header.
pre_write_mst_fixup() can therefore overwrite usa_ofs or usa_count
after validating them. post_write_mst_fixup() then reads those field
again, relying on them still being valid.

    This issue predates v3.
    Could you send a separate follow-up patch adding
    usa_ofs < sizeof(struct ntfs_record)
    to the checks in both post_read_mst_fixup() and pre_write_mst_fixup()?
This would exclude the entire common header,rather than special-casing
an individual overlapping field.

Thanks,
Baolin.

> 
> Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
> Suggested-by: Baolin Liu <liubaolin12138@163.com>
> Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
> Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> ---
> Changes in v3:
> - Reword the subject and the first paragraph: the rejected arrays extend
>    past the record, while an array that ends at the record boundary is
>    still accepted, as pointed out in the Sashiko review and by Hyunchul
>    Lee.  No code change.
> - Add the Reviewed-by tags of Baolin Liu and Hyunchul Lee.
> 
> Changes in v2:
> - Apply the equality-case bound to pre_write_mst_fixup() too and add
>    write-side coverage, as suggested by Baolin Liu.
> 
> The write-side test passes a 1024-byte record with usa_ofs 1020 and
> usa_count 3 to pre_write_mst_fixup().  The unpatched kernel reports a
> KASAN out-of-bounds access; the patched kernel returns -EINVAL cleanly.
> 
> v1: https://lore.kernel.org/all/179634588249.811561.2216961267966619066@skku.edu/
> v2: https://lore.kernel.org/all/179653694340.214440.17561939068271018302@skku.edu/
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

