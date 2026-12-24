Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798083478;
	b=cHtaGp89PS/1++TxxXsuUwimnssxQJMUCdZ8/X3cxtxSHIuF3Ee67jEA0QVxz8zurhXa
	 p+A/IpdWpRtFPu0tbyQmWqUmyT57MEZsifC0VAKVudFuZl8FWJRCDxZ4UQiZjfRJpUALh
	 /+/VR1jthlcHEnwZpiKNy5DtcOGXXb1Xes7apYJ7ZwoIae7Q0s8MaEBbJJ2lRmm4VcDK9
	 HOfxDPJUasHbUuoEBjR8xHbkBsJxIodk9u/Dgkp804ZoxALABlZmGN/Yd/1UUYYjssDHn
	 9ee+zElSQ+P+34dg4znaQEBx4+ua/MMwUYgkLNptUdanPWWlX4Ef8RSFx6z/noQUlMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798083478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nP4d8dXbCCkhbbO94IUMtUklTaDo9wkzpX2uzWt7T6A=;
	b=H5UDx/jRbsIoSLdGEGxAYGGSu2xVohLV15NePbyiQopgcCbLLz5ZR5p/rd8hs5NVYohw
	 yamw2R60mwmqQ3wNwI8OEHjezkAabLArZtnTOHF/bv/04y07ToMdpzsHrAFSQlpsfIWxy
	 oPVXiQo1atijNIyZj7bbGIjjJHzIEgqG+d5qC250tGNV5WTy13aPCWPXQA5VFYM3CpyV/
	 hAt2iuepjVlPtxq8dBOw9p/EahWGfc142MiA2VIXr51Pnn2jjb/0JTyGkw2jv+dnwS3yv
	 DUQdGY5uwD3rZvTgV5wHK9RMgpHFm83lsQrTcpaiMWtF6KxCcUO8hnxcnp1MR5sIpgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wpGJFwa6;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59D89606A31A
	for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 03:37:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59D89606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wpGJFwa6
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-91c1f548f87so27544006d6.2
        for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 19:37:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798083477; x=1798688277; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nP4d8dXbCCkhbbO94IUMtUklTaDo9wkzpX2uzWt7T6A=;
        b=wpGJFwa6l3lNHWdoXeRrjbVMuqdjEuroTteho4IKlvxPOuSvaxIQwkyAP/tVXnH01O
         3O2sMd9w1CLKFbDKMLFmshnMS9VzXqoL2t5KqyoLFOwPlxqxoLTTMrywcU8Vlfd0wOei
         OrdGzvt9AwI9RxSlKKwA7oMGFFG83CHZ7DGt35E50hbo7jkLW+zv42+tNxnsGJPqoL/9
         YluPt6ESq1tnYDwyFqZdIJA+8SW1RuhgQFsCl+pZsZRz60Ea0dpu/tZ5hdNUn/hF3qUI
         F8/v33FEBGqg72mw4m2r7KxT0tj/3nHLDLvzXgktlSgF/DMCMcZ1Ou7O5lqqmOEB/MKo
         EbzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798083477; x=1798688277;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nP4d8dXbCCkhbbO94IUMtUklTaDo9wkzpX2uzWt7T6A=;
        b=ue2MECuc5Hci1QGM1h3qrsS+TyD34ym80p5Vr1BYZje7EsBwYBwZYnL9msuSQ5XLJi
         aVOrXaTzQ9+2BFO6x839JDcoG89nE/4z1hqXSPoBktRx7cNyzd6ggfeJhKjlAl3A6QWN
         IlW78Ww6YzEdhjtoHY44vMMFpojG34uiGXO/D2W5a5bgp4NpA8TCHc0aAdJ8R7h3My4n
         H2WREHhZCtzd8IieJbvpF7802MSi6tQFUWSQqF0Vs3Em5UWtzPSfUw0oTemx0w5R6bm6
         RaRnJDZtrzkuJVyG+7Cxk5TXRt3oN81+PqFUF1jp+XuGNDScXMWYxbhjkycaovWuufCx
         DgqQ==
X-Forwarded-Encrypted: i=1; AL+hErFyBguSpP4FvtJYQ/3+2RUE9zJ7hIJp+uAZiGnhXTmCrQi/u7jZdfc63Pg12ApguXb4FwGO@lists.linux.dev
X-Gm-Message-State: AB4q+uFvGpuOzbhn5vJAt8Vu3NPD3o9wLDpkySh5lmG+D9u73OJ2mqU1
	XrEdOY6WWP0YkjiMeWyJwo0zhTJ8AbNh0LhMxxJgdJXDBmgxwM8KUlUt
X-Gm-Gg: AZFdTZeSAl4cF9K7pHsSQYvDVVqGAaimZA41o2qFUe8dEVMOc/kErjcbh3Aqr4PjcVn
	v4BB4SMpVQEw68RSzDOoDAk+0/zjNPp6/tz+/YwAY+oyJkmfegA8Avt7zTxAuHHojbs3VFu2MpU
	MI5cAYryF4qxNHJfz0Ir9P0zQsPXTWviWlTYrFOU7DjZ7nw9RFvOZo5JSUMy2/WziDDlaLZfOHA
	rSjXfMqV57gnBYTl4cySCjxfyzLgQUghGnVRUcoe5lSHhElSw5aAdayEGH6lCfxSom9unZvQB5g
	UNammLvUIz7399Dt7wVszLNQEpiCsxJ9IUe77w/ixdHAy1zrZ8YrNzgIQ9DV6GN4sapPnKhZf7/
	1V2vzbul2iqi0w6BcJpYdRuuxpuLmUKineI+7EBIuHN+0fmO3JgyvAT8VjKRNELBER90dNI/JCf
	aBntndHx6B3omNxwyu6l9wIdxb4KwVRY50bFx2X4xwgOPCP10fUIjF9DHhfuQbXA3k7YNRG3PA7
	T7dX/Jr+YCA6yIqNAXcsjhgr6yGbg373lm5BHrHRRxkJqugr5R7jRq1ym9LatGfA75YOO3T7oWL
	4xUEI/sLkbhiVU9LXIfn0MPKOBsbpS2Dh3EX5IE/kzQrlcXDOhfZEvN6rZEfZQJAaN0+tZxWQbj
	YxZWswV/HD2OKM0S0NGXD3lE2jp/npcVaxOxgE0Yo3fc2oGMPtFsK
X-Received: by 2002:a05:6214:3d05:b0:924:830b:1c04 with SMTP id 6a1803df08f44-9249fdc335dmr208605276d6.57.1798083477213;
        Wed, 23 Dec 2026 19:37:57 -0800 (PST)
Received: from battlestation.localdomain ([65.254.2.140])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92482a5bc04sm106512446d6.16.2026.12.23.19.37.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 19:37:56 -0800 (PST)
From: Richard Varone <rich.varone271@gmail.com>
To: liubaolin12138@163.com
Cc: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	ntfs@lists.linux.dev
Subject: Re: [PATCH] ntfs: accept old mapping pairs in an attribute that ntfs3 emptied
Date: Wed, 23 Dec 2026 22:37:52 -0500
Message-ID: <20261224033752.2632127-1-rich.varone271@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <799357af-cca6-4666-892c-0c48eb317e4a@163.com>
References: <799357af-cca6-4666-892c-0c48eb317e4a@163.com>
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, 24 Dec 2026 10:15:52 +0800, liubaolin wrote:
> Two cases are still open: after O_TRUNC, which leaves the attribute
> resident, and after a named stream was written or deleted. Could you
> test those on Windows?

Hi Baolin,

Thanks for testing the patch. Both cases work on Windows 11 Pro
(10.0.26300.10251).

I used 4 KiB and 64 KiB clusters. Before ntfs3 emptied them, the files
and streams had one run, many runs, or runs spread over several MFT
records. Then ntfs (ntfs-next d2faffaa16da with the patch) did one of
these to each:

- file: open with O_TRUNC, then write nothing, 5 bytes or 200000 bytes
- named stream: write 5 or 200000 bytes, open with O_TRUNC and write
  nothing, or delete it

After O_TRUNC without a write, the attribute was resident each time.

Windows reads the right contents from all of them, and the deleted
streams are gone. chkdsk finds no problems, without and with /f, and the
contents are still right after it. Without the ntfs step, opening any of
the emptied files or streams on Windows hangs.

> I think accepting is right: the attribute is empty, and refusing only
> leaves a file that can be read but not written.
>
> What do you think?

I agree. If ntfs does not accept the attribute, Windows still cannot
read it. With the patch, each step above fixed that.

An AI assistant (Claude) ran the tests and drafted this mail.

Thanks,
Richard
