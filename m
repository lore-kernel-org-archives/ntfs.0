Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798163172;
	b=UDPOWJuIMHMe3A7iCMR9Ly4cKYXUSAypNxqAgLP57o1eRmve49JPu1cWi+5nqOSAi3UZ
	 mC8ZLwq9fkVsoVfocfLED3xzuGv6iP0Tx3HevUnUlMU0Kd7MW2ooaN0lRJDV21dzk+oFP
	 Esg+Z+0rO6AKsqv715mn9w3Qtz4vkqTSlOOyAZJpdDMFq8WzVpfOnF8a9VvxaKeeXkznw
	 zLgELe4q+oBpLOSyXUUHTWRQc3oBsYwaR3ZAIzi8Fy0EasozIQHWPzmNnyp+W+IEcuVhN
	 KlrbInRIQV5RcZCASPrWsMuyDsY49FlFGYMO1swysnAor1hBTYFLp1rJ4PYKaL8z+/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798163172;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=nGwWOh79NIo/g43yPmhdu00gmgvSVTb5TXLGodsi8z4=;
	b=ReZU9yz/RBKcZTG4LTwZAwzjGfOetHseFUYSjDLm6NAnSvFf5Ec0tYkUqrQDhMpTtesP
	 KaSaCQO6TZlTCpfufJV67FYH9c+BpJT6kJcI3QRlI4g1BVdxD2lqcp/9hUHQrBXFAw9mA
	 BFRpNc2Rj4TbR/wy8ctnQExpeffp8UZwBDLTXJLOlnG09qqvuZRBmMh+L2kTYb3f2e18j
	 6sNRYL8vMcMnEvrNZWus8UaQK3NfUSublcXTl1R5Sg3M6jalx5N5NTKTZnytvn2RAFEGu
	 BlqsdCkjeq5oSo1kccA1Kxhtbj5H1oCaIoF4lYxn3ZY8JOvpvwUUUvicwCxSodq7Pzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Hws673Z3;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7617606A31A
	for <ntfs@lists.linux.dev>; Fri, 25 Dec 2026 01:46:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7617606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Hws673Z3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=nGwWOh79NIo/g43yPmhdu00gmgvSVTb5TXLGodsi8z4=;
	b=Hws673Z3MwEz5o/DT77X9V9m1IuohsDiBkzl2eyYFjXJgc5P6dM6ExTRrADV+7
	+U1NbW2xtZdnnIaZYXkvJDVaWysoo5TH9iuRPa0hR2PZEjmCmyDp5e597Kj4g8OU
	0fUgz1vi2O/DIxvtWR3IXQS+Xa+FFCE+rI1RME6KbKW88=
Received: from [IPV6:2409:8950:6ed:703:72fe:cbf9:848d:f482] (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wC3LaHdyi1rvBpgQw--.63948S2;
	Fri, 25 Dec 2026 09:46:06 +0800 (CST)
Message-ID: <35a40bb9-05ec-4747-a77e-e5c7f9fd49c3@163.com>
Date: Fri, 25 Dec 2026 09:46:05 +0800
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
Subject: Re: [PATCH v2] fs/ntfs: fix invalid name_offset when an attribute
 becomes sparse
To: Zhu Tianhao <zhutianhao75@hotmail.com>, ntfs@lists.linux.dev
References: <SY0P300MB03126F449BD4183EE99C4944DE26A@SY0P300MB0312.AUSP300.PROD.OUTLOOK.COM>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <SY0P300MB03126F449BD4183EE99C4944DE26A@SY0P300MB0312.AUSP300.PROD.OUTLOOK.COM>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wC3LaHdyi1rvBpgQw--.63948S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZrWDZrWxJrWxXrWDCrWUCFg_yoW7JFyxp3
	9rGryakwn3Xr17X39Fqr47Xa4ruwn5Cw1UXryDK3W3CrWa9a4xJFWFkFyY9w12yrykXw17
	tF4Ygw17Wry3ZFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zR3xhAUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6R4Q2mstyt5MsAAA3T



在 2026/12/24 22:53, Zhu Tianhao 写道:
> ntfs_attr_update_meta() converts an attribute between plain and sparse
> layout by shifting name_offset and mapping_pairs_offset by 8 bytes (the
> size of compressed_size).  The shift is relative: it assumes name_offset
> already equals the size of the non-resident header, as written by
> ntfs_non_resident_attr_record_add() (0x40 plain / 0x48 sparse).
> 
> That assumption does not hold for attributes created by Windows, which
> writes name_offset = 0 for unnamed non-resident attributes.  An unnamed
> attribute has name_length == 0, so the memmove() is a no-op, but the
> unconditional name_offset += 8 still runs and writes 0x8 -- an offset
> that points inside the non-resident header.  mapping_pairs_offset is
> correctly moved from 0x40 to 0x48, so the Linux driver reads the runlist
> fine and reports no error, while Windows chkdsk rejects the attribute:
> 
>    Attribute name of type 0x80 and instance tag 0x3 has a conflict in its
>    mapping pairs. The attribute name offset is 0x8, length is 0x0, and the
>    mapping pairs offset is 0x48.
> 
> chkdsk then deletes the $DATA attribute, clears the stale sparse flag in
> $STANDARD_INFORMATION and inserts an empty $DATA attribute, which makes
> the file size collapse to zero even though all data clusters are intact.
> 
> Note that ntfs_non_resident_attr_value_is_valid() (a83e82b0ec3a, "ntfs:
> validate non-resident attribute offsets") deliberately validates
> name_offset only when name_length is non-zero, because name_offset = 0 is
> valid for an unnamed attribute.  ntfs_attr_update_meta() contradicts that
> convention by shifting name_offset unconditionally; the reverse direction
> already avoids the underflow with "if (name_offset >= 8)".
> 
> Reproducer:
>    1. In Windows, create a plain (non-sparse) file on the volume; Windows
>       writes name_offset = 0 for the unnamed $DATA attribute.
>    2. Boot Linux and punch a hole in the file with
>       `fallocate -p -o 0 -l 32M <file>` so its runlist becomes sparse.
>    3. Reboot to Windows and run chkdsk (scan only).
>    Dump of the $DATA attribute shows name_offset = 0x8, mp_ofs = 0x48
>    and flags = ATTR_IS_SPARSE, while the runlist remains self-consistent.
> 
> Keep the existing name_offset when it is 0 (Windows layout) and only
> shift it for the layouts where it actually points to a name or to the
> end of the header.  The memmove() of the name needs no change: with
> name_length == 0 it already copies zero bytes.
> mapping_pairs_offset still has to move by exactly 8 bytes, since the
> compressed_size field appears at 0x40 and the runlist must start at
> 0x48; this keeps the "length - mapping_pairs_offset == 8" space check and
> ntfs_attr_record_move_away(ctx, 8) valid, so no space-budget changes are
> needed.
> 
> Fixes: 495e90fa3348 ("ntfs: update attrib operations")
> Cc: stable@vger.kernel.org
> Assisted-by: WorkBuddy:Hunyuan Hy
> Signed-off-by: Zhu Tianhao <zhutianhao75@hotmail.com>
> ---
> Changes in v2 (Sashiko AI review):
> - [Low] a83e82b0ec3a modified ntfs_non_resident_attr_value_is_valid();
>    there is no ntfs_attr_record_is_valid() in fs/ntfs/.  Fix the name.
> - [High] Keep the relative 8-byte shift instead of recomputing and
>    8-byte-aligning mapping_pairs_offset, so the growth stays exactly 8
>    and the existing space check / move_away(8) remain correct.
> - Leave both memmove() calls untouched; a zero name_length already
>    makes them no-ops.
> 
>   fs/ntfs/attrib.c |   11 ++++++++++-
>   1 file changed, 10 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
> @@ -3846,7 +3846,16 @@
>   				(u8 *)a + le16_to_cpu(a->name_offset),
>   				a->name_length * sizeof(__le16));
>   
> -		a->name_offset = cpu_to_le16(le16_to_cpu(a->name_offset) + 8);
> +		/*
> +		 * Windows writes name_offset = 0 for an unnamed attribute
> +		 * while this driver writes the header size.  Keep the
> +		 * Windows layout instead of turning 0 into 0x8, which
> +		 * lands inside the non-resident header and makes chkdsk
> +		 * reject the attribute.
> +		 */
> +		if (le16_to_cpu(a->name_offset))
> +			a->name_offset =
> +				cpu_to_le16(le16_to_cpu(a->name_offset) + 8);
>   
>   		a->data.non_resident.mapping_pairs_offset =
>   			cpu_to_le16(le16_to_cpu(a->data.non_resident.mapping_pairs_offset) + 8);

Hi Tianhao,
    Thanks for the patch.
    I checked it on a volume whose unnamed $DATA attribute has the
Windows layout (name_offset = 0): after fallocate() punches a hole, the
current code leaves name_offset at 0x8 while mapping_pairs_offset moves
to 0x48, and with the patch name_offset stays 0. An attribute with this
driver's layout still ends up at 0x48, and filling the hole again gives
the same result as before.
    Looks good to me, thanks.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Tested-by: Baolin Liu <liubaolin@kylinos.cn>

