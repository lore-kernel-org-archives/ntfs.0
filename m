Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796988275;
	b=vt2YXpOgtmehCIWJyLh+RRFaBvoRQDOW1d+VDQtXprxzMtTbCFXcOhU0pbN4nr3uUyWj
	 SevueoVPrD32t6QQdihaHUyp+2LQJymCOQunmCW1c1mwOV2Fx2x0HGEe518g03Ga3I11g
	 UDFPtUJXGwz0iM9p7bDZuHmnYH5licjc9OWR2ptyeBbOH/7soxAo5rbv8n2iP/tt/N29F
	 BvBIYtdD7OVDfqkmsV6eYGtesJ1WRZiBaTcSKNwPi8o8imfAF0AkkO3aVY6ZBebkHTrAy
	 eSn2j4ffxNh7514aOCk5w07UTxECVVErk8wUIBqTt96OcUXoTbvcmnhLuj3aZaFCMJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988275;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=qq5v+K0SQdufj4KBVGeB+hYYS6pMK6PWWyd6M4vhHx8=;
	b=nmI72atttgPufo6POs3wM80wPlmrG+blHYO5sJSpCaOwCRU9SHi3BeUJsTr7mxpzetdW
	 8PZGJLeoWdowkemOPzbK376xU/Ha2ebTqWn6irlombz2VS3bUzSB+QsAh91nuAK2FOzKf
	 SL61imaFyDFaW3Nk2C1zPxnmL5OaqbtTnXoYjKwsQ040oCXbwMlZBLql6a/V4cknSq6kd
	 GXuM5XYAM4xtvuzL5ewd+wWg+2xksj0uWlBxOXAHA2YFIXdXAZXYvcQllUkSl1JtKQHhD
	 C3oZ4/ySDliJ5mUSgeGGlTfPI0dao3775F/E43k1MxGFNvZhMwM36kUbY6Z2YUUrNJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=CcbB0L3k;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9C41606A327
	for <ntfs@lists.linux.dev>; Fri, 11 Dec 2026 11:24:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9C41606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=CcbB0L3k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=qq5v+K0SQdufj4KBVGeB+hYYS6pMK6PWWyd6M4vhHx8=;
	b=CcbB0L3kWuIupoS84/Jm7ohu0YXhavbM4mvKl4wBBTypqAJTOb8mHo4UzaRAmi
	SK8MAlwc/SUs7ySx8Qi9DDt50UD5LyQhCMt3iALblqdf2qaz/T+yVieXAcVu4Cot
	7jwdzyQiGPE9iT6LSJremA9N9/3bktT9J2CJO1D/YYIp8=
Received: from [IPV6:2409:8900:1a93:1297:92ec:52c5:fd1f:3323] (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wDXXzdb3Rtrv01CPA--.51606S2;
	Fri, 11 Dec 2026 19:24:13 +0800 (CST)
Message-ID: <324fbe58-f910-44ea-a10e-6aefef830eb0@163.com>
Date: Fri, 11 Dec 2026 19:24:06 +0800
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
Subject: Re: [PATCH v8 11/18] ntfs: revalidate a buffered write's mapping
 after its clusters were allocated
To: Ernest Borowski <ernest.borowski.git@proton.me>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>,
 Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>,
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev,
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org,
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>,
 stable@vger.kernel.org, Baolin Liu <liubaolin@kylinos.cn>
References: <20261211-b4-ntfs-delalloc-fixes-v8-0-41e2bcd7b099@proton.me>
 <20261211-b4-ntfs-delalloc-fixes-v8-11-41e2bcd7b099@proton.me>
 <179697849678.2672791.17424891578865067847.b4-reply@b4>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <179697849678.2672791.17424891578865067847.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDXXzdb3Rtrv01CPA--.51606S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrZFWkGF18uFyxur48XFW5KFg_yoW3CrXEg3
	s2v34kKw18JFy3JF429a1UJrsaqay0qFyDJrykJ3sFq34xtF1Duay09r93Xr1rtrWvyr1q
	vryDZF4rGwnxujkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUUD3ktUUUUU==
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6R4w+msb3V6pcAAA3X



在 2026/12/11 16:41, Ernest Borowski 写道:
> Hi Baolin,
> 
> This patch still carries your Reviewed-by from v4, even though
> v8 changed the code. I should have dropped the tag.
> 
> In v8, ntfs_read_iomap_begin_non_resident() sets a validity cookie
> on the delalloc mapping that iomap_zero_range() writes through.
> If writeback allocates the cluster and reclaim drops the folio before
> it is zeroed, ntfs_iomap_valid() catches the stale mapping, and iomap
> retries the zeroing. That is the change listed for patch 11
> in the v8 cover letter.
> 
> Could you take another look at v8 of this patch? Until you confirm it,
> please treat the tag as dropped. I will remove it in v9 unless you do.
> 
> Thanks,
> Ernest

Hi Ernest,
    Okay, thanks for posting. I'll review this series.

Thanks,
Baolin.

