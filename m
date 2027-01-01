Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798802853;
	b=rChEuNXjqkdRXcEhqCBrRdrGjwnOqJ6u60a7V2nL+8wxuBCdONuxlPP3mPDiSbWk7uzv
	 m19h7i7AwsVUXahgFlcWGYLjdp+eIeYsnRXvZU5w3dXrsoTa3KON2FUWdi+KLqYzyOpaa
	 f63QhekwNEyOrjPkcMUjUfRnF5cbwn/k+An3IpQjhWxVgwBYgcC4ZGxMhHMUG3krnqp9n
	 64SbCHe8bqSNcmWrCFyZeDULqaSnoTO0/whJv59kMGfgQ3K2bIHWbrXHHsubOFHge+JOE
	 GXX/RX53m6p7iOnwfZbdFE46phbfVmpANlavjjEljDTnYFyP+piidmrY43QkFcHoQYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798802853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=At8zN2wAswqNv7kIt7XvfR5xCXRvMybNVzfHajM7OeI=;
	b=IaSpZVGKnwTp5Eec6bgb9WnnyzR6ZFxPB5TWAW8fFX/oOo5tTXuQvaLPu9Ckl5yNla/J
	 xslx2sSTyJ09u0IF1+cAFd1LKfsqnzMb8faSzUpfghSv1V4RmiJUmJz1Cn4V6fh0JNwN5
	 nfgKqdXU1TGqP4N1LbBjebJnx/SJjLwo7oGHo/j1Zl/pCLc5clmyqQbuN+ycdc0elPfqb
	 NJMcJrp4bVSRd2e7N3JBiXWExwqMQ7kcuK8RVjHCLzbJLQ69Dn8uUJM3OIJpsQn8Gj4NU
	 NqsjeGSQIixhtm1CLRrjyVQwqD1GS5VozS+2bjneFShLkDQiOCJwThJEEABjiVnWBSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qmsUZUDG;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EA66606A31F
	for <ntfs@lists.linux.dev>; Fri,  1 Jan 2027 11:27:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EA66606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qmsUZUDG
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce1d6df6071so3957944a12.3
        for <ntfs@lists.linux.dev>; Fri, 01 Jan 2027 03:27:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798802852; x=1799407652; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=At8zN2wAswqNv7kIt7XvfR5xCXRvMybNVzfHajM7OeI=;
        b=qmsUZUDGei9uKC4zkv6MDcDdg/m5EUiQV5zp/KUVPUxYsw0PU/sDEth4aNbkTPym3i
         EktLsaGycofYkuBzrWVI4G7MP/1grm9uh8YA+6Qe3XPI5gcE/Izlw/uF23qQUDkoSY2r
         YRkqEh1nVgSQVr4MjYKZBwlOshv96oxFBc6P1PS2YRg52BWk2vdsqxpCz3a1BcHdVNoC
         B3WkY2Nzce9zvuL9wx7Pgp9wKWDEUI4wKWgWjPR42XoNSBVD4Peun0qiUnGvpralpjNV
         WNlhT8xMQB1R9jt78N9m9uJGSJsV3IBYptEtDdlbM55HI5h9FuDeEfn855qcie5x/ri9
         PAvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798802852; x=1799407652;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=At8zN2wAswqNv7kIt7XvfR5xCXRvMybNVzfHajM7OeI=;
        b=OQ7l29Sed5LcAN/YEKox3n0bZbHxju9yhBE51Zr4Ha/JlzMFl4ySA4c3/m/r1Th+if
         CGG+mZkP13IpnRn4v1qr6uzzoZtYkHXi9FNUQBTQWpppplS9ZNAdeqxmDoYRxZ4HWGYW
         PCyxvii0r6etEpKeVov8xN5tg5z7mbpfEzreUZNLpJGF8pZDr6uzqy0d2RfTaexIcq59
         PP3F+93h3vqnsqgxH4h5S5k14hlMa914BuBrYSbST3XTzXrdqQnMJCBNxTKnCmccZd3d
         1oTYs0R/iFftfhC39usuutitrllPQXzLpMmFXHACCUvbebhYbB7NjxiRy6UFwHqIXlib
         W6XQ==
X-Forwarded-Encrypted: i=1; AL+hErHmVS9nad9ClKB9H3m/yuipREjJyB7ieb9yH3fjppSYnUziytzL0vTkNlPoNAbajNjfJoD1@lists.linux.dev
X-Gm-Message-State: AB4q+uFwilzVCVeHXSApzv4goZlttbijYFoVo8iGnIKKXFgV7qS+0LLr
	jbOF+ixd91FfKFAF4ZjxrA8gzPPDOCVEwbDy9vDYf6TPeEcFgal9I+Y+
X-Gm-Gg: AZFdTZeROoCRYt36eqcT0aDzTilc5GC7I6DS2/RF4H7FVC6XmyyijgnlkkMCfYZjzN9
	BtrQAI74w4x8X316k368QYxYGs5G2rlBbg83S7ZqO/G+46evcacU8DovMeXqDMjj+l+OVdMPCOh
	yUtse3uqSPg8M4Gi+VDEsQciyI+EpjISdcHWY4mLm6t+zZopAT7mk+ljiMOdCnFKO1cFlQjaG0v
	Jlqv2IrxFFnAumPAk9HuDbxItav6CwVzX5zJgqq+OZmUa1Z5KWZPWH9CM5cMnlU8o57Z/TUDaVM
	YuG6NyTYv6YYxrvmS46jCdMc93ReCaLgBQCFut5UN4t2SA6TezE3qfnG4xe8XtrwNEziB7ZLVQj
	dWBI0zlMbsPhZ9gLZjpPRr03IfTQn47qzKyNVxtWF5GbsZ8JnKyw53yiMnLjh7PnPWb1QrI17oM
	qj26lFnx8NOFbe7HU9zHchvUmZ+NELXV380Ph6AfXI/go0RbrIjqv/5/6IjN/EJeDgXyjFImY5x
	EYzoBx+zt1qzGGRxBdH8qGpu5FKWoRB6U2Jhpf2mwo1e4D7bMO0a0R2rZQwuYZxlotEmIUvRbds
	NuJRtf+43Gvz5h9sRDqe1WPQTeH9Wi0diuhzcxJtpEYQ8bVvkIpT16Ctl2tI/lg09diI5iP4iq4
	RdSA=
X-Received: by 2002:a17:90b:3c0f:b0:3b5:81bd:3050 with SMTP id 98e67ed59e1d1-3bbbb8db112mr21338368a91.47.1798802852236;
        Fri, 01 Jan 2027 03:27:32 -0800 (PST)
Received: from localhost ([211.173.3.137])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462530e6sm28922212b3a.26.2027.01.01.03.27.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 03:27:31 -0800 (PST)
Date: Fri, 1 Jan 2027 20:27:28 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: dd <zhongling0719@126.com>
Cc: =?utf-8?B?5pu+57qi546y?= <zenghongling@kylinos.cn>,
	sashiko-bot <sashiko-bot@kernel.org>,
	linkinjeon <linkinjeon@kernel.org>,
	liubaolin <liubaolin@kylinos.cn>, ntfs <ntfs@lists.linux.dev>
Subject: Re: Re: =?utf-8?B?5Zue5aSNOiBSZTogW1BBVEM=?= =?utf-8?Q?H?= v4 0/3]
 ntfs: refresh stale mappings after a runlist change
Message-ID: <azeNoAsJy-mVq20B@hyunchul-PC01>
References: <3tjtaz8crsgz-3tjy9mqraw9w@nsmail8.2--kylin--1>
 <azXoMGJ4kPy9OMez@hyunchul-PC01>
 <12ec4d83.5ddd.1a2cb472391.Coremail.zhongling0719@126.com>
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
In-Reply-To: <12ec4d83.5ddd.1a2cb472391.Coremail.zhongling0719@126.com>

Hi Hongliing,

On Thu, Dec 31, 2026 at 04:46:06PM +0800, dd wrote:
> Hi Hyunchul,
> 
>   the load is UML on 2 CPUs with PROVE_LOCKING and DEBUG_ATOMIC_SLEEP, a
>   fresh 4 GiB ntfs image per run, 60 seconds each, four shapes:
> 
>     append          four threads rewriting a file at EOF with 12KiB
>                     writes, fsync every third write
>     append, fsync   the same writers, no inline fsync, a thread that only
>                     fsyncs those files every 1, 10 or 100 ms
>     overw+holes     one thread overwrites a mapped 4MiB region of a file,
>                     another punches 64KiB holes further out and writes
>                     into them, with the same fsync thread
>     mixed           the previous revision's load, fsetxattr growing $EA on
>                     four threads with two readers, a named stream program
>                     and an appending writer
> 
>   A pass always needs its first mapping, since the writepage context lives
>   on the stack of ntfs_writepages() and starts empty, so I counted that
>   apart.  "extra" is what the counter cost us, "run end" the begin call the
>   end of a cached run needs.
>  
>     shape                  calls    reuse  extra  first  run end  extra/needed
>     append, fsync every 3  239675  201174      0  38462       39          0.0%
>     append, no fsync         3739    3341      7    385        6          1.8%
>     append, fsync 1ms      145667  137844   2519   4902      402         47.5%
>     append, fsync 10ms     143231  135329   2855   4654      393         56.6%
>     append, fsync 100ms     78664   74371   1579   2532      182         58.2%
>     overw+holes 1ms        535044  481815   3325   2713    47191          6.7%
>     overw+holes 10ms       608332  545251   3600   3093    56388          6.1%
>     overw+holes 100ms      565314  500962   3058   2949    58345          5.0%
>     mixed                  667746  602729    663  24116    40238          1.0%
> 
>   Against all the mapping calls the share is 2% or less, 60 begin calls a
>   second at the most.  Against the begins a pass needs anyway the fsync
>   thread rows are near 50%, because most calls hit the cache and never
>   reach a begin.  There was no fsync thread in the earlier run, it came
>   from the writer every third write, which is the first row and gives zero
>   extra: a pass finishes inside the run it mapped.  Your shape is the
>   second block, 0.6% of the calls.  The count of bumps is not the cost by
>   itself, the run without fsync took 444339 of them and lost 7 mappings.
>   No run gave a lockdep, BUG or WARNING report.
> 
>   The share I gave when replying to the review of this patch, 740 out of
>   87818, was counted against a run without the counter and did not separate
>   the first mapping of a pass.  The table above is the split version, on a
>   larger image so the writes do not run out of space.
> 
>   At 2% or less I would keep the single rule and leave the sites as they
>   are, unless you expect the append pattern to hurt more on real storage
>   than on ubd.

I also tested v4 with courrent overwrites and hole punching followed
by writes to the same file, while a background thread called fsync()
at varying intervals.

I didn't observe any noticeable regression in write throughput or
fsync latency.

Looks good to me.

Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>

--
Thanks,
Hyunchul Lee
