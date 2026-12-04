Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369798;
	b=5oW1//ON5ldfwt3iMC7ZKymMripufjGd1F++Hh3Li4ieMkNphiKt5N/pc7WJ7qwTEcDB
	 XTvnWxC1fvU/+H3Mk3tbEb0mHywHvNGfBrfWNKsKKv4O9NaCv4XDAded/wg/r/kFJUG6E
	 XsOPwdiI9rxeTJmrAep0mp6l9SwMVnsMgHHxrQWR5hnmEIRXfF7H/a+oYeNq2c3iNfWZc
	 arJtb6fS/wFgYK5QWuecccG9D/GoEXSU8JnCYvzjxGKXfrwq+bkxx8kqq/SObPsZgSvNo
	 CZPLzWAd8B1V1tQdSSb+FqXqMEifcQwXz+xMdCx3DZEW6tcGdspR40ziob3JWMfuzyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369798;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=JdqgQ39uK6/a4EK2xHvsS1XyUwGHgRqdGcc43ri9kxg=;
	b=ZY5Z69xsu65Xv3QMrmq6V+htLgzTGnxkR87hbzEoip7sEcnEZ25n+J2kcT2OjQaTB55e
	 KRhDsclYYFB178sHXgFN5FkM1aHWyl5kvONZDfth0i7BXz1zNXB+ZJBjg0LKV58jJdcXU
	 yNfaiauvCDijlIcHwuUcNLxO5HoSCw8RgkOP/1g/a24JFPEyoZPLFEXR9Wt8vEE/yAsCy
	 dMZ3l5/KVFFXEje2xDrwBgMeT7f2R0b0G89jd14X0QOKfTUs7SFR1j8uy8VwYZOtcMyBa
	 2YhZ1CiUsY1tfWo29UcQ5R8SNw9/70Z8A5ou4uys9uzd68B7HKmMpV5wL/OdCTWWVIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Sv9yDOxt;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FABC606A330
	for <ntfs@lists.linux.dev>; Fri,  4 Dec 2026 07:36:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FABC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Sv9yDOxt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=JdqgQ39uK6/a4EK2xHvsS1XyUwGHgRqdGcc43ri9kxg=;
	b=Sv9yDOxtAZ8gl1lDAPIDvWwIxA0SU4GHX3Bj73291H5rYpk/5C5nToY9lSsoI+
	6KWMBgBdngocXNEKXVfytC+3pI5fxe5XGsi1O3sXqlmcN9s+j8XJ5t2RDj633Z8B
	B3P9l72amDi9TP4ardrwiOKG14zocU7oMIGS5eixH0ldE=
Received: from [IPV6:2409:8900:1fc7:c434:7504:5cc7:aed1:e845] (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3b2hvbRJrjI79MQ--.33896S2;
	Fri, 04 Dec 2026 15:36:17 +0800 (CST)
Message-ID: <9a259a13-38f0-4e5d-a93e-af26120ed541@163.com>
Date: Fri, 4 Dec 2026 15:36:15 +0800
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
Subject: Re: [PATCH] ntfs: reject update sequence arrays ending at the record
 boundary
To: Kyuwon Cho <kyuwon.cho@skku.edu>, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev
References: <179634588249.811561.2216961267966619066@skku.edu>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <179634588249.811561.2216961267966619066@skku.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3b2hvbRJrjI79MQ--.33896S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7urWxXr1DAw4UKF1xKrWUXFb_yoW8CFyxpr
	sxCF1Skwn3KrW2kwsF9w1rAFW8Zwn3Aa1YqFW8Jr17u3ZYqw1vvr4jya4rWFWftFZ5Jr1q
	qrn2gFZ3CFyFvF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Uj4EiUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6hHWoWsSbXG7nAAA3O



在 2026/12/4 13:13, Kyuwon Cho 写道:
> post_read_mst_fixup() decrements usa_count, then accepts an update sequence
> array whose last element ends exactly at the record boundary.  The restore
> loop advances the USA pointer before each access, so its final read starts
> at the first byte beyond the record:
> 
>    BUG: KASAN: slab-out-of-bounds in post_read_mst_fixup
>    Read of size 2 at addr ff11000013f98c00
>    Call Trace:
>     post_read_mst_fixup (fs/ntfs/mst.c:87)
>     map_mft_record_folio (fs/ntfs/mft.c:159)
>     ntfs_read_locked_inode (fs/ntfs/inode.c:794)
>     ntfs_fill_super
>       (fs/ntfs/super.c:1114 fs/ntfs/super.c:1742 fs/ntfs/super.c:2818)
> 
> Reject the equality case so every update sequence entry starts within the
> record.
> 
> Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> ---
> This issue was found by an LLM-guided test generator used in our research prototype.
> A reproducer is available on request.
> 
>   fs/ntfs/mst.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/fs/ntfs/mst.c b/fs/ntfs/mst.c
> index cc6363413449..9d659ab45cc3 100644
> --- a/fs/ntfs/mst.c
> +++ b/fs/ntfs/mst.c
> @@ -37,7 +37,7 @@ int post_read_mst_fixup(struct ntfs_record *b, const u32 size)
>   	usa_count = le16_to_cpu(b->usa_count) - 1;
>   	/* Size and alignment checks. */
>   	if (size & (NTFS_BLOCK_SIZE - 1) || usa_ofs & 1	||
> -	    usa_ofs + (usa_count * 2) > size ||
> +	    usa_ofs + (usa_count * 2) >= size ||

Hi Kyuwon,
    Could we update the bounds check in pre_write_mst_fixup() as well?
    It also decrements usa_count before the check, but still uses > size.
    When usa_ofs + usa_count * 2 == size, the final *(++usa_pos) store 
would write two bytes beyond the record.

Thanks,
Baolin.

>   	    (size >> NTFS_BLOCK_SIZE_BITS) != usa_count)
>   		return 0;
>   	/* Position of usn in update sequence array. */

