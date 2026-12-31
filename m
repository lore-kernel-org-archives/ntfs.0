Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798694965;
	b=AeNQcQXlde33cj4GYR/r+F1DjwTdxnuMDxaykc/F34aXXjVxOb9cgxo4Ii8D9v+WHpsH
	 t4eZzw8UlfSyaKa3vOLAwNqS9Wo23bfqJgmiW/lrC8oZvo7Gr9aUSQHznG1fdM4ZtEhIR
	 US1UnGTNLc+WwL6ieJ8fzdKaUqTaP9tvqGQukQu10/FcKdaiPz0IEn32cxe48GRN/zzvV
	 DTiaZfVkpaTCsc4LxzedG8JChQPdupy+HUlDxkmPmPO4eUDpFixlXuMJE8rW59oT1kogc
	 3WSb+nN/oSWCzOFCep0ad0SdfyAudCNFjQQh49cepQB6aEil5wGpFgoku9MJVefc08A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798694965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=cPsg5VkeM6kTqzBWEtz404TIzrigHbCljWvqAz6vByg=;
	b=siWeuPT47ku3XiZ24Lbi8grD3ZNXNnjqhItfPno7hT/Ukgl/CGwZi/8cg5VbOqrlmf7r
	 g34gbR4x5QEiUpRLwTVJ+Xy2GEkYaN5fyuabcBGnT6Np7zrr15sl/ChLspCtPoDZqXEdz
	 IpznxGOIEaEpEfLlHzj6N0Jdb/XnbOa6SbpA1zKWSpBpTWe1RnVewHiefWdMgkEBwy5Lo
	 MNqw2SpOIrg/zYuUYiwOU8uwR2YghXSMdODlxj3ebwnR3m5/JCmIOJbX1DTR+uMCJdwHc
	 VVIvLIVdVwt8IMprdbvqbTvLqJ9kCIlMqtMfJGmXqhG0FOeczy3UY99HWZZsYJru+gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ge1w8Fq4;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCF67606A31F
	for <ntfs@lists.linux.dev>; Thu, 31 Dec 2026 05:29:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCF67606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ge1w8Fq4
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-89d6bd67045so4237132b3a.0
        for <ntfs@lists.linux.dev>; Wed, 30 Dec 2026 21:29:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798694964; x=1799299764; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cPsg5VkeM6kTqzBWEtz404TIzrigHbCljWvqAz6vByg=;
        b=ge1w8Fq4+CQ9ws8PgJebQje58lSu3XGH+wje+tXFOtP8a+AGRroX1MMWgKwEd4jLcE
         rMxWZXaUItu3Fk6HohbE6ibjX6jrCgLbrFbeYg9Uz1RGEqvyJw8oDv00tA+VAKcovAB3
         cxHXlcIxJTyq/VF6BUlcYsWUYtqqJLHQjWx0JnweSVCxdP3GNv6W9vPS7nKg9+iT3/cI
         LIY0vrYpdcFT8SXz2bYH/eItYzlTKmAjoAUeExym4Q0BBJp4l4bQAerotxLdriXskjwD
         bT4XGthjZGODrgqQdzET06LXTvuQPpwAAmqD+x08z0ULbdnr7jmeL5M8HGmO1cvmvOVP
         JxDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798694964; x=1799299764;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cPsg5VkeM6kTqzBWEtz404TIzrigHbCljWvqAz6vByg=;
        b=wvEtKxF+Oe47vJam1oVAr3ISRebsBX2yrIIY1bG86Gbaof89wFWWMxCO56ccW957CH
         ESIRIPvw5ubunKHlfOnQOsIOnvOeOaNaqtMoFCkI/53G5wzSPhbVNKj6O1OX1gAMSpn9
         dWOxX+bIMFNjlkYtS40XNekcC2OnS0yljSlLUzb9VAPwtaBSCrqmvHnqC8W24ZBLz+mQ
         HbZjj1WmW4QLAevDskIzgnXWPJnE8WbXLj4HliSOx/h54XgxCEFGPLUOfHlbLXVcm+83
         lKrSEB3xD/bM9CsYgVw6V27UDyflnISbzRrmI+TB70iEPAejqUNTYCP3D9sgMdTypfke
         BFIA==
X-Forwarded-Encrypted: i=1; AL+hErHdRnVLzos6PL6sJReLcWnaJTjFr+TJnx+bV4RkvbeCsErBleH9dk3zW2Jdq5kvpCiJb/YJ@lists.linux.dev
X-Gm-Message-State: AB4q+uE+TLs0WdkXGHYlsXyIf36siu2SRqbI7UQPkM7CWFBJ3Xd4R0rD
	j06MOebSb2VntImWNC44n9KkE+tIBLnJZfnuubHPIzKnaNr47Q7mHvJy
X-Gm-Gg: AZFdTZfXeyBk+vDCj0TPVukAaACg35zTy2PNRBh7pQdSySNt8hyWLHP8escHDaRguil
	tdjjr3Eyz8OUQQd0CeOevUCztstCJebsxPUcWmuR0WM55zbUdPVY3crO//Rt6CGmWTslijR/efp
	NzBwoD4wHsU3nJYBqbJBWovMUZiWvNbSgZ5mCL5ZDW1kA7lApWcXIws2vpOvngzwWU0fAwk0whq
	QHkwNPm+RyI39xBV/qkOCsTMW6mJmryZZPi5moQtGJqBa8e6iT05oV+21aTNrbmboVHhV5r0ZxA
	c+ci4aOZG/xdDHSmTv5jQB2Bsc8Kd8Xy4hSFrYYXhNCEUntE4oh/a7P227CMHGiTOslRoBGuVkP
	y36qRB2za/DfkKK7KjxWEXDff/alGCm3AKwH1YGaJN8YZTntndP3wUkJASObKUf8k++aCXK60Uz
	iGzgsrRiCmip+KUnZLreXiuLBLX6nl80jMD/jzEEFkUyLKjSbp29fENWheFOz4xn5cqgXj9cgUL
	trrXzPoX/W8QOTwsKK0f7MEhbsrgJZF8z+Dx0pjNHaHZa2Bad0gOWfJ220PRpHVnRdEsZCqo16y
	5uZxYVHkvRbjcVVP+95YrX3FcDM8Sn8A28PSCe/w0ZBrtLawU3GWdqDcB4TZPTksgIe2FdEa2k0
	MnUqwRA==
X-Received: by 2002:a05:6a00:1916:b0:8e2:a121:fe32 with SMTP id d2e1a72fcca58-8f274e31079mr17551627b3a.29.1798694964046;
        Wed, 30 Dec 2026 21:29:24 -0800 (PST)
Received: from localhost ([211.173.3.137])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628f8e7sm25467835b3a.48.2026.12.30.21.29.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:29:23 -0800 (PST)
Date: Thu, 31 Dec 2026 14:29:20 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: =?utf-8?B?5pu+57qi546y?= <zenghongling@kylinos.cn>
Cc: sashiko-bot <sashiko-bot@kernel.org>,
	linkinjeon <linkinjeon@kernel.org>,
	liubaolin <liubaolin@kylinos.cn>, ntfs <ntfs@lists.linux.dev>,
	zhongling0719 <zhongling0719@126.com>
Subject: Re: =?utf-8?B?5Zue5aSNOiBSZTogW1BBVEM=?= =?utf-8?Q?H?= v4 0/3] ntfs:
 refresh stale mappings after a runlist change
Message-ID: <azXoMGJ4kPy9OMez@hyunchul-PC01>
References: <3tjtaz8crsgz-3tjy9mqraw9w@nsmail8.2--kylin--1>
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <3tjtaz8crsgz-3tjy9mqraw9w@nsmail8.2--kylin--1>

Hi Hongling,

I generally agree that we can leave the optimization of the append
paths.

I'm curious about the workload you used for the measurement. Could
you share more details?

Did you run a seperate thread calling fsync() in the background on the
same file while the writes were in progress? If so, did you try
different fsync intervals to see how they affect the remap rate?

Also, it would be interesting to test concurrent buffered overwrites
of an already mapped region and buffered writes into holes in another
region of the same file.

--
Thanks,
Hyunchul Lee
