Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957661;
	b=euweDvidq+UOTUfpIa6UazBFsOqY3g8sh5gz1eUUFgKxKMzIxsmW6UvwtVZmPHA9d0xY
	 Ab613+9KmS+i9LmkDjjtD52iOZq2MtocgK6hVlLn7jMfX7HJO+WhDtPSDOBrJZBKl33Tn
	 Co1HFEhn5g58IfjeBmzfR2tDcxqRSW1yBFP7Qtp3hxHQqmIObnYxV+m5iHW8bZcoMIt+q
	 X2ofoZVs1pnQIgYSKhOtPMan/MP8VQqTQ5qQIV+xgIlYpsXX1xNWqQDY3x5v6FTIYCsyL
	 AkFDIzp9nFoT8vG+/XIU1d6YicH2HLFvSUdhvCPeFoDVnoWF0arWFg+Bs3PUcqAD/+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957661;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=1LhM1pBVxuNh0oeTmFFPbPGP+aZI36sxcLOJcyI68Ho=;
	b=2/xD/a5Qru85+f0CKn+OwwXYqg1VxotcJwymFoqYfHIvr/XtZMlqO6//uIE2DVvlDyG7
	 x+ri/aZOLWyEgkCEGUjH9ON3nlYhPujLTKV7lSovzKZ/cBZTn7vatlr/1jvQo7V75WIBa
	 unnBhVuQxpDPltD5Qi7sMnCe/2DyjjORrCyEI0lwnQnkd5TAy81HtQKqlVi59QGXDH0Z9
	 amPEMyMkH0B/96bfiD+hOzxgFUzLSmI0R76yws5+7HQrT0vAE1v78ArvIUWUcqX0EY1Xu
	 AiUEOo1wDtwxspjUhOJnC077KW2NoeMA5Ng9vfzE0kVQlyK5Y4PIRAbs1gSMah2aT8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=JjoN0ljP;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10BB4606A31D
	for <ntfs@lists.linux.dev>; Fri, 11 Dec 2026 02:54:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10BB4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=JjoN0ljP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=1LhM1pBVxuNh0oeTmFFPbPGP+aZI36sxcLOJcyI68Ho=;
	b=JjoN0ljPLWEgA/fHbzysHUyqWakomtby5iz4iX00XO3fFNeKgsWj1ywYTdxlw2
	86WFCfobou1A3rAM+a4EqL2EnXN+VvcPk/Y90+KkDPLjp8TVGTgHjTjchxBZbmi3
	qntaiBr0I/9w77up3Y5Y2ZLgeXzLNdBYombwTfu/1TPVc=
Received: from [IPV6:2409:8900:1a93:1297:92ec:52c5:fd1f:3323] (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3_0XOZRtrEsU_Ow--.59962S2;
	Fri, 11 Dec 2026 10:54:08 +0800 (CST)
Message-ID: <78d109c5-7d3b-45fd-b3df-5c1710ec2150@163.com>
Date: Fri, 11 Dec 2026 10:54:06 +0800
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
Subject: Re: [PATCH v2 0/2] ntfs: zero the old end-of-file folio before the
 file grows
To: ernest.borowski.git@proton.me, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org
References: <20261210-ntfs-write-pagecache-extend-v2-0-3d196ecae3a0@proton.me>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261210-ntfs-write-pagecache-extend-v2-0-3d196ecae3a0@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3_0XOZRtrEsU_Ow--.59962S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxCr1UAr17uF1xXFykJr4fZrb_yoW5AFW3pr
	ZxtrZ0gwsrKw42qr1Sgw1jqr95Jws5Xa13Ga42qr1xZrn8Xw18XFsYq340qFyrJrWxtr4U
	Ja10v3s3ua4UA3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U24iUUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6RAv+WsbZdDVIQAA3e



在 2026/12/11 04:23, Ernest Borowski via B4 Relay 写道:
> A store through a shared mapping into the folio that holds the end
> of file can be lost, or bytes stored past the end of file can become
> file data, when the file grows. Writes, truncate, fallocate and
> the stream write ioctl raise i_size before they write-protect and zero
> that folio, or never write-protect it. Patch 1 fixes writes, and
> patch 2 fixes truncate, fallocate and the stream write ioctl. Under
> the invalidate lock, both write-protect the old end-of-file folio and
> zero it up to the new size or the end of the folio before the size goes
> up. They keep the lock until the size update and any zeroing that
> follows it are done, so a later store waits in ->page_mkwrite() until
> then.
> 
> The reproducers are in https://github.com/xerrni/linux-ntfs:
> tests/eof_folio_race.sh, tests/mmap_eof_extend.sh and
> tests/mmap_store_after_extend.py. On ntfs-next they fail 48 of 101,
> 8 of 265 and 6 of 95 checks. With this series all pass.
> 
> Changes in v2:
> - Write-protect and zero the old end-of-file folio before the size goes
>    up instead of unmapping it after the size change. v1 still lost
>    a store made through a writable PTE between the two size updates
>    of a write.
> - Hold the invalidate lock across both size updates of a write.
> - New patch 2 for truncate, fallocate and the stream write ioctl, which
>    had the same window. It removes ntfs_pagecache_extend().
> - Patch 1 now has Fixes: b041ca562526, the commit that started raising
>    the size before the copy.
> - Write-protecting avoids the read faults that the unmap of v1 caused
>    in other mappings. A 100-byte append to a file that is mapped and read
>    on another CPU takes about 800 ns, against about 650 ns without
>    the series and about 3800 ns with v1 (medians of 10 runs
>    on a non-debug kernel).
> - Link to v1: https://patch.msgid.link/20261209-ntfs-write-pagecache-extend-v1-1-d637b8a31106@proton.me
> 
> ---
> Ernest Borowski (2):
>        ntfs: zero the old end-of-file folio before a write extends the file
>        ntfs: zero the old EOF folio in truncate, fallocate and stream writes
> 
>   fs/ntfs/file.c         | 74 ++++++++++++++++++++++++++++++++++++--------------
>   fs/ntfs/inode.c        |  5 ++--
>   fs/ntfs/inode.h        |  2 ++
>   fs/ntfs/named_stream.c |  3 ++
>   fs/ntfs/stream.h       |  1 +
>   5 files changed, 61 insertions(+), 24 deletions(-)
> ---
> base-commit: 4c99144c5e44ef57c3f620b0e0451f6e61780800
> change-id: 20261208-ntfs-write-pagecache-extend-7286909671ff
> 
> Best regards,
> --
> Ernest Borowski <ernest.borowski.git@proton.me>

Hi Ernest,
    Looks good to me, for both patches. 
  
  
  

    Ran your eof_folio_race and the two mmap tests in a QEMU guest with
lockdep on, on ntfs-next and with this series.
    On ntfs-next the race loses the store in almost every writable PTE
round and 10 other checks fail;
    with the series all pass and the kernel log is clean. 
  

  
  

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn> 
  

Tested-by: Baolin Liu <liubaolin@kylinos.cn>

