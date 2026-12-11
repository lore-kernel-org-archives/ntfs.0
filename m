Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796954960;
	b=cOI1QIG9+w14LFimd7mEUxQL0ac1/95N/+A21VC0Ux/8HbnBI530zqKn2YEPDh7Eb7gW
	 sJRmLUS5aj1QGcRAXFwjX9aHejcVqwOniPV8o7P+zdO3/y2N6p6qS7OTJ2GwdcBjABBRq
	 a+lq8IRS8SNZ1h+ZpEJB0EV3AkNnuKjDuL9aWW/v2SmaBgExI67/sLaZ1bbWkapHVdl3t
	 q6CoUqrcpH1oXzoS6gDprRWeYchkBjjxR5JIsHvAdN6qA20A0hbM3nlvSdRtG5n3i/bhi
	 sPE5jItLd2eJEmWuWiEuWAGKva7wiXlnEeNlwcEy/Py+wNVXkfVhTKX3b7jAVAo5jjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796954960;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=l1CyR+2AxHP878m5KnLOZ5r7YT+nzwGw8GSnhxygMhM=;
	b=cVaefa+eK6JpFPq4Gre4DLe5ypvRPtKtp9UFsZMNEDOOpuKg4BNrBpBeT1UFxGEpLWtb
	 2fDwKJZmJH/b627Lrenx9RL3ULEkF3ZGPM2+08tQFfIOCy9WOkgdv95bQGQ87rYyI6mW4
	 +G+lDm6K+7A2XFiU/MI3u6VM7bd06lTVN2dVTwFu+Dm30Kzrf9sDhbsdblGhU870IQop6
	 snOh4DSDXKpci+tmTiQRn1J1pSMXoQUyORxPYg1TaoKCoSSujVishr+xGGtT4i95+oRI5
	 9rl5Z/TlaHECqP7Ywd6nRX3zrnXNpbMiXeshyg0Z+/y2/aGLvlEUjJaDCuH97IrZzyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TwNOS8wJ;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 072A3606A31A
	for <ntfs@lists.linux.dev>; Fri, 11 Dec 2026 02:09:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 072A3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TwNOS8wJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=l1CyR+2AxHP878m5KnLOZ5r7YT+nzwGw8GSnhxygMhM=;
	b=TwNOS8wJtY9PgQWrVPSn2rkuVU6S2V3e5UuUs7qepZN+lw+KO9MTAkfjoDM7P5
	OyrvOcuFCHVp6ySExXrPassAEwL3tpGcma2ZHN5yXm/PnFBX4SBc1KuYyfkrV+kD
	kH7ccoq6G82qrxTRDf2zMYG9ZIyagGLoxXEnDphjyHTvM=
Received: from [IPV6:2409:8900:18e3:2584:7a0a:9367:e609:527] (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3f_k6Wxtrw2Y1Ow--.1218S2;
	Fri, 11 Dec 2026 10:09:00 +0800 (CST)
Message-ID: <9fc7660e-521b-4b33-9687-6faaff523bf3@163.com>
Date: Fri, 11 Dec 2026 10:08:58 +0800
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
Subject: Re: [PATCH 4/5] ntfs: do not consume delalloc reservations for
 compressed writes
To: Ernest Borowski <ernest.borowski.git@proton.me>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>,
 ntfs@lists.linux.dev, stable@vger.kernel.org
References: <20261210-b4-ntfs-compress-fix-v1-0-e47c6b90a93d@proton.me>
 <20261210-b4-ntfs-compress-fix-v1-4-e47c6b90a93d@proton.me>
 <179695136536.1302860.3681054584904657198.b4-reply@b4>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <179695136536.1302860.3681054584904657198.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3f_k6Wxtrw2Y1Ow--.1218S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZrWUCr4rCFWrZrW3Jr43ZFb_yoW8Gw45pF
	WUKrZ0yr4UKr1FyrZFkr10qa1jg34Fya42g3W5Jr9IvFn8ZrWxuFZ7Wr4UuF1UurZ3Gr43
	JanIv348Wa4qvrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U24iUUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6h2HUmsbWz3FTgAA3-



在 2026/12/11 09:09, Ernest Borowski 写道:
> Hi Baolin,
> 
> This patch makes the same change as patch 7 of your large folio series
> [1], which you posted a week before this series. I missed it when
> I checked the list before sending, sorry about that. The reproducer [2]
> gives the same result with your patch alone on ntfs-next as with this
> one. In both cases the compressed write no longer takes clusters
> reserved for a buffered write.
> 
> Since it fixes a bug in released kernels and your v2 is waiting
> on my delalloc series, I would like to put your patch 7 first
> in v2 of this series, with you as the author, and drop my patch 4. Your
> patch applies to ntfs-next as it is, and my current patch 1 (patch 2
> in v2) then only moves the fixed call into ntfs_cb_cluster_alloc().
> I would leave your code and commit message unchanged and only add Cc:
> stable@vger.kernel.org and my Signed-off-by. You could then drop it from
> your v2. Is that OK with you, unless Namjae prefers to pick your patch
> directly?
> 
> [1] https://lore.kernel.org/all/20261203040352.1161120-8-liubaolin12138@163.com/
> [2] https://github.com/xerrni/linux-ntfs/blob/03b1e1d92c03/tests/ntfs_compressed_write_errors.sh
> 
> Thanks,
> Ernest

Hi Ernest,
    Thanks for your work.
    Please go ahead with this patch, I'm okay with it.
    I still need some time to test my large folio series, and I will drop
this patch when I post large folio v2 later.

Thanks,
Baolin.

