Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798711139;
	b=vE36LWLczLKVnYK8wBybDdAweJJrDtgNp4R+BQT9bVAqOs2voSYVheHw8vmltdbHRSPF
	 uDZk0GyGkQJ4MWKABsq7mO306N9ca96D1Fxwz0CXvdrvyLn7ko+pzXZXw2DwuaehWkOCO
	 bzVWQTCT+OflZ+txf9n8UnrJM3G/mRAd6/58zxjGnj8jsKkSBmk93B8kD2dNrVlWgv9fL
	 WF1q2ueRl3lH8D0ngNAxVNYfM1rqO0W+WyEHakOkFrIs+LnduKD7iy146Qp3HAW/XpjFw
	 Y48OlL++TMdK8f80+mf8NwBDs5AcwUajEYdCnJyEKQPOZWnUjt2+Ep/yx+KvYNqOOYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798711139;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=7ac1KcaiyucL3dJstEylAHUxetGmE0E7401Wl65v1j0=;
	b=0Q1fqBOcCLOWFe5bnhBosXnzgXVtGl3+0duTvM8xJATng8zW8vhUZ5A3SbbUE7lLqvyS
	 cvxDn2dkCllJ6w4cz26IAWFGu4/q97/F/Y+OzDNzEpTukvjGupKDATPxCfTgDMQBksNyZ
	 WeJUzcYqvfAiZ99j2F7uke/tKUt9x7vHxYM9k9YqkiAjlatzlYuq2kAJQwJdr5QAS54ec
	 4wBJEbAfJIJBjVoW4dF+GXethYDVgLH8tQY1dFz6LQHx/zuBDpSE6dYx2njtOB2Hsakck
	 yMF4qARKGbLKbaFctZW9erRRkZ7t4uXf5ZJDsgO+becznpZcSXuw9+IsF+Cf4EvnXRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DAJlhp9i;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AD08606A31F
	for <ntfs@lists.linux.dev>; Thu, 31 Dec 2026 09:58:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AD08606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DAJlhp9i
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=7ac1KcaiyucL3dJstEylAHUxetGmE0E7401Wl65v1j0=;
	b=DAJlhp9ih/i7D1qLc2WLZcce8YNlvodY2kgN69KiNmOQ1Wc2gub8FNdFhuwWVK
	hoB6KW59i6G9qYghNydivpzYBvNrNDmi+qX/aQuVaZ4VugmtJZFbNKZoOb9ZjJen
	AziqBl7etqdGg8nBQFe8PKsiJ1XflGR5l4w2uYn3nwOxY=
Received: from [IPV6:2409:8900:18f3:2b99:7523:d434:4989:3ad6] (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3H+M+JzZrYJUFTw--.48480S2;
	Thu, 31 Dec 2026 17:58:23 +0800 (CST)
Message-ID: <acdd8e2b-cd63-423b-a334-35525a581e24@163.com>
Date: Thu, 31 Dec 2026 17:58:22 +0800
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
Subject: Re: [PATCH v4 0/3] ntfs: refresh stale mappings after a runlist
 change
To: dd <zhongling0719@126.com>, Hyunchul Lee <hyc.lee@gmail.com>
Cc: =?UTF-8?B?5pu+57qi546y?= <zenghongling@kylinos.cn>,
 sashiko-bot <sashiko-bot@kernel.org>, linkinjeon <linkinjeon@kernel.org>,
 liubaolin <liubaolin@kylinos.cn>, ntfs <ntfs@lists.linux.dev>
References: <3tjtaz8crsgz-3tjy9mqraw9w@nsmail8.2--kylin--1>
 <azXoMGJ4kPy9OMez@hyunchul-PC01>
 <12ec4d83.5ddd.1a2cb472391.Coremail.zhongling0719@126.com>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <12ec4d83.5ddd.1a2cb472391.Coremail.zhongling0719@126.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3H+M+JzZrYJUFTw--.48480S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGFWrXFy3WF4xJF4fZF48Xrb_yoW5Kw1rpa
	yfKFyDJr4DKw40krn7AF40qFWrA34fGF9xXrn5Gw1DCwn8XF12gFW0kFyUWFWDu392gr10
	q3yF9asxCrWDA3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Uho7NUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6h9BDGs2Jz+lOgAA3i



在 2026/12/31 16:46, dd 写道:
> Hi Hyunchul,
> 
>    the load is UML on 2 CPUs with PROVE_LOCKING and DEBUG_ATOMIC_SLEEP, a
>    fresh 4 GiB ntfs image per run, 60 seconds each, four shapes:
> 
>      append          four threads rewriting a file at EOF with 12KiB
>                      writes, fsync every third write
>      append, fsync   the same writers, no inline fsync, a thread that only
>                      fsyncs those files every 1, 10 or 100 ms
>      overw+holes     one thread overwrites a mapped 4MiB region of a file,
>                      another punches 64KiB holes further out and writes
>                      into them, with the same fsync thread
>      mixed           the previous revision's load, fsetxattr growing $EA on
>                      four threads with two readers, a named stream program
>                      and an appending writer
> 
>    A pass always needs its first mapping, since the writepage context lives
>    on the stack of ntfs_writepages() and starts empty, so I counted that
>    apart.  "extra" is what the counter cost us, "run end" the begin call the
>    end of a cached run needs.
>   
>      shape                  calls    reuse  extra  first  run end  extra/needed
>      append, fsync every 3  239675  201174      0  38462       39          0.0%
>      append, no fsync         3739    3341      7    385        6          1.8%
>      append, fsync 1ms      145667  137844   2519   4902      402         47.5%
>      append, fsync 10ms     143231  135329   2855   4654      393         56.6%
>      append, fsync 100ms     78664   74371   1579   2532      182         58.2%
>      overw+holes 1ms        535044  481815   3325   2713    47191          6.7%
>      overw+holes 10ms       608332  545251   3600   3093    56388          6.1%
>      overw+holes 100ms      565314  500962   3058   2949    58345          5.0%
>      mixed                  667746  602729    663  24116    40238          1.0%
> 
>    Against all the mapping calls the share is 2% or less, 60 begin calls a
>    second at the most.  Against the begins a pass needs anyway the fsync
>    thread rows are near 50%, because most calls hit the cache and never
>    reach a begin.  There was no fsync thread in the earlier run, it came
>    from the writer every third write, which is the first row and gives zero
>    extra: a pass finishes inside the run it mapped.  Your shape is the
>    second block, 0.6% of the calls.  The count of bumps is not the cost by
>    itself, the run without fsync took 444339 of them and lost 7 mappings.
>    No run gave a lockdep, BUG or WARNING report.
> 
>    The share I gave when replying to the review of this patch, 740 out of
>    87818, was counted against a run without the counter and did not separate
>    the first mapping of a pass.  The table above is the split version, on a
>    larger image so the writes do not run out of space.
> 
>    At 2% or less I would keep the single rule and leave the sites as they
>    are, unless you expect the append pattern to hurt more on real storage
>    than on ubd.
>    
>    Thanks,
>    Hongling

Hi Hongling,
    That is in line with what I saw here.  With truncate, punch and collapse
racing an fsync loop, a probe in ntfs_writeback_range() counted 187
forced remaps and every one of them came back with the same mapping,
so the cost seems to be the begin call itself.  A faster device may
shorten a pass, which would narrow the window in which a bump can
land, so my guess is that real storage would not make it worse either.

Thanks,
Baolin
> 
> 
> At 2026-12-31 13:29:20, "Hyunchul Lee" <hyc.lee@gmail.com> wrote:
>> Hi Hongling,
>>
>> I generally agree that we can leave the optimization of the append
>> paths.
>>
>> I'm curious about the workload you used for the measurement. Could
>> you share more details?
>>
>> Did you run a seperate thread calling fsync() in the background on the
>> same file while the writes were in progress? If so, did you try
>> different fsync intervals to see how they affect the remap rate?
>>
>> Also, it would be interesting to test concurrent buffered overwrites
>> of an already mapped region and buffered writes into holes in another
>> region of the same file.
>>
>> --
>> Thanks,
>> Hyunchul Lee

