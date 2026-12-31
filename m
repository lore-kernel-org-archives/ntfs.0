Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798714849;
	b=UuHY61mwIFUbsOheMtRTtnwFXyaGHrpY4IOrBNQEnQgyzDzTcPMto8dvfve892ommOLf
	 KBXobyL056v0Ky6kGOQGagXxWuwApjDRJDwJnL3gscjYz1lGQBuNULXwKtuIDQV+88mIP
	 Go72NxnDaqjen+v5QYrwd2zKB2dXuMw5E5IpyZZonKvMYbUA4wua79mrYrkG82GZgtrge
	 78YR/DNLt0gBkUq7Beo73H7YFIm3KkFta4rMo7WMmKovxeRcG/niFiBf7eetYzAou4GxK
	 jZeKz/1YG0l6Ddn5OFhgzChfCLscRSut/Fhicc2I3mE29UtKHDeSdvVXV1EFyMv1tlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798714849;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=ZhsmA2EuQojBS1TxG/6/yaMSkUF8niTF7tqN7C6Kdu0=;
	b=RkTO5Lnnpb/Rw7xPW5I9QlFFdFvN6KGmySKMQhtcXN1jIAe8q3IdcjIVy/OmdPtcC0OZ
	 i5M4c6eAre4PrXuC7Ju3alKRvC/1Zfaoak5a9/boJ6qNGyJWUZx6nAObaN5J2QNWKdZib
	 /Y+Y2bLVBm9NKV5n4UjgsE/y/g7CitGiXd0vxqzzEdeMra60vNyEpIwUJQnbf4tkc2ERr
	 EwOA/02wdyaZmLN9OuSY4yvDnkNas9u7WNfzFXjmhBqvGDYelu8ByuQiif2vnYsPtD4Cb
	 ZokSosPtJV/K093l795W3U3OwjMEJaKQ6jLQjou8ZG6Ewiit+fOYOkRHJ+1XiJeBxLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=dgSbCXE3;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9821606A31F
	for <ntfs@lists.linux.dev>; Thu, 31 Dec 2026 11:00:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9821606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=dgSbCXE3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=ZhsmA2EuQojBS1TxG/6/yaMSkUF8niTF7tqN7C6Kdu0=;
	b=dgSbCXE3LpAW+Dtnr8YzVAbCFeSBXHm4DGLcHh+Fmv9Lm/azwIKQlix0KujfGE
	DJ16cK8jVRZYAjHOpXRtBdrXS1GPdX5UfMG6rf56bb0ezoujtw4/kz/gvil/jRX/
	cn7TI3up44oq/dstAF9yIwIoLR4b+NErw8x1e5SUma9CU=
Received: from [IPV6:2409:8900:18f3:2b99:ff9:2b79:b846:7c57] (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgDniZPONTZr4HbkOw--.61400S2;
	Thu, 31 Dec 2026 19:00:31 +0800 (CST)
Message-ID: <66b9386b-0cf6-43ea-bbe2-c47f03a8a8b5@163.com>
Date: Thu, 31 Dec 2026 19:00:30 +0800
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
Subject: Re: [PATCH] ntfs: fix error code in ntfs_attr_open()
To: Dan Carpenter <dan@pereq.eu>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Hyunchul Lee <hyc.lee@gmail.com>, ntfs@lists.linux.dev
References: <azYhl65elnmzDliS@stanley.mountain>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <azYhl65elnmzDliS@stanley.mountain>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:QCgvCgDniZPONTZr4HbkOw--.61400S2
X-Coremail-Antispam: 1Uf129KBjvdXoWruryUGryfWF1DAr13Xr1UWrg_yoWktrb_ua
	n2vFWkKFyUJF9Fk3ZrCrsYyw4Iq34xJr1vqrs8tFyIga90y3WkZr4kXrs8tF47Ww15Gry5
	Gr1v9F1rWF9IqjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUU89NDUUUUU==
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6hDptGs2NdBk8gAA3J



在 2026/12/31 17:34, Dan Carpenter 写道:
> The "err" variable is zero here because the ntfs_attr_lookup()
> succeeded.  Set it to -ENOMEM when ntfs_ucsndup() fails.
> 
> Fixes: 495e90fa3348 ("ntfs: update attrib operations")
> Signed-off-by: Dan Carpenter <dan@pereq.eu>
> ---
>   fs/ntfs/attrib.c | 4 +++-
>   1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index c9e5e06a3fc..3207816bafd 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
> @@ -3313,8 +3313,10 @@ int ntfs_attr_open(struct ntfs_inode *ni, const __le32 type,
>   		if (a->name_length) {
>   			name = ntfs_ucsndup((__le16 *)((u8 *)a + le16_to_cpu(a->name_offset)),
>   					    a->name_length);
> -			if (!name)
> +			if (!name) {
> +				err = -ENOMEM;
>   				goto put_err_out;
> +			}
>   			newname = name;
>   			name_len = a->name_length;
>   		} else {

Looks good to me.

Hi Namjae and Hyunchul,
    This branch cannot be reached today: both callers pass I30 or
AT_UNNAMED, and a lookup with a NULL name returns -ENOENT for a named
attribute, so a->name_length is always zero there.
    This one is a cleanup rather than a fix that can trigger.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>

