Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710300;
	b=kJZjxbDRp6NRmBaZtTFYCYx/E9FriiK17AxtGjiCd2jkRCkh+6HprZ+DntosZ5Da0nvO
	 qv7s6qUFNQbs0BBbaAezl5PVYPVrzjMrNbHFVoQtuozPrzzC3KUsawNGNCdmCCYJ5T3/L
	 X9rRbKo5IUrkNZlv7ERNir7KnzroP5HTF205TZZVj2qZED/mHBiKaQTWn43mbcQTEnJS5
	 aGhoH3zraTwBxarflm2pOsG9DbuLVUChK8fDNvHWKJ1nHjJr5WFcoUkWaIJsBMuui2fmh
	 HNG3jglTfPO4NX0oUPSJvMxLGUuvDKjD21Pzhdf1VDcfMxIdLs68ILFl3XVo3MLZGvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710300;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=qvoPrsRSpGg2/MWn4S0vbZnfjcD2FkIfspOWg0eaGwU=;
	b=5rHpTlXt9kUxDZppSAKR8bZM0F1YGPBMqxeGSovJXrOjDF35vOuJFJ/gVPdtCjNqYNBA
	 EFGwg4jWkLUdQRwbuR8kFGkvIKI63hEjHuHLV8lOuHMFfzCjjjHp1d30OCtX1SvZVkp3l
	 19j4CbtyNEJgwd6/fd4XtFtckxqQ+UpUqNPapJuCeDq+DV+B5TerZ8sxRb76OhPJaF2sz
	 zAolin0cgPGc6TH2gYagAKHFgDDOuUl7SGuazK23hyH3wrytDbkM72WEOUL5wBnDItPKK
	 feTC5lOQOGO7yr/J843v4O5PNSZR/Gd01RDEaEWjBmdBdJ8KLUaDIau4so4eY8Jft6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="nED/RFWU";
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD4FE606A31F
	for <ntfs@lists.linux.dev>; Thu, 31 Dec 2026 09:44:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD4FE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=nED/RFWU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=qvoPrsRSpGg2/MWn4S0vbZnfjcD2FkIfspOWg0eaGwU=;
	b=nED/RFWU9Lfj6b9ZCI4ZbUgGsx/sLHPe5B7cEZ511Z0/66kkgUfDfAjeaSPYJ7
	KKDp/a282ISHH/v4GOnMhL0/KuHobvsE261PjtE37gAU2W079JRDOjEwQl1LuxgE
	l9YUxkwv5GhKaHepXsM1OXfMRSJRWwUTXthcq+u0cnZfw=
Received: from [IPV6:2409:8900:18f3:2b99:7523:d434:4989:3ad6] (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD3nxj4IzZr9aN8Sw--.7570S2;
	Thu, 31 Dec 2026 17:44:26 +0800 (CST)
Message-ID: <2d5c5740-3d02-4576-8bc6-62c2296bdc6a@163.com>
Date: Thu, 31 Dec 2026 17:44:24 +0800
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
Subject: Re: [PATCH v4 1/3] ntfs: drop the dead runlist store in the
 make_non_resident error path
To: Hongling Zeng <zenghongling@kylinos.cn>, linkinjeon@kernel.org,
 hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev, linux-fsdevel@vger.kernel.org,
 liubaolin@kylinos.cn, zhongling0719@126.com
References: <20261230071430.3255566-1-zenghongling@kylinos.cn>
 <20261230071430.3255566-2-zenghongling@kylinos.cn>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261230071430.3255566-2-zenghongling@kylinos.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3nxj4IzZr9aN8Sw--.7570S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tFWDWr4rtw18Zw4rAr48tFb_yoW8Gr1rpF
	ZIyFZxtw4UXr1xKan3Kr409w1Fqw1fG390qr15Cw47AFZ5J3Z7tFy3KrnYv3Z3trW0yrZ8
	tF17ury7GFZxXaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U6xRgUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6hpvOms2I-o3cAAA3m



在 2026/12/30 15:14, Hongling Zeng 写道:
> Every path that reaches the err_out label of
> __ntfs_attr_make_non_resident() arrives with the attribute still
> resident: the function returns -EINVAL up front for a non-resident one,
> and the only store of a runlist array happens once the mapping pairs
> have been built, after the last error check.  The ni->runlist.rl = NULL
> on that path is dead code.
> 
> Wrapping that store in the runlist lock, as an earlier posting of this
> change did, takes a lock on every failed conversion while nothing looks
> at the runlist, and bumps the change counter of the later patch on a
> path where nothing changed.  Drop the store instead.
> 
> Suggested-by: Baolin Liu <liubaolin@kylinos.cn>
> Signed-off-by: Hongling Zeng <zenghongling@kylinos.cn>
> ---
>   fs/ntfs/attrib.c | 1 -
>   1 file changed, 1 deletion(-)
> 
> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index c9e5e06a3fc7..af3a24101345 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
> @@ -2370,7 +2370,6 @@ static int __ntfs_attr_make_non_resident(struct ntfs_inode *ni, const u32 data_s
>   		ntfs_attr_put_search_ctx(ctx);
>   	if (m)
>   		unmap_mft_record(base_ni);
> -	ni->runlist.rl = NULL;
>   
>   	if (err == -EINVAL)
>   		err = -EIO;

Looks good to me, thanks.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>

