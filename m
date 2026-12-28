Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798435868;
	b=vEf4NiINaPJLJUADcugcQjIwRuEoEkHy8BGUErAwYa3237E7OSlSxh9Q3UhpM41n1ikn
	 qj2zvUN2J/RPqcO8JV4vl14hdO+Qy+I9RnZ+B0u2UfChVXkHLqmkFS5B1ftGmdXwzucNJ
	 AE/O0mrDl7gteG2/ItTkeNNY0GFgPW7+lod7+v/3FWIqCjsZmgISaUU1HhXDZ92ygK4bc
	 o28NE9PZ74BElAoBQV5vcGJwVbNx7blNX12KYfbPucm1GCcyfsHURyYbMQBJ819w6AhYb
	 lRH4HenEazaz3R8GF5u+rmQac5dnUwhMT4EVr/axc4JDrrb4EeQkponzNxzfd6xxCgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798435868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=HPpF7nnR4BVrxQ9tOTgwdXc58tb3LcleMkWIVrd/Wr0=;
	b=1ts0tN5GgdUVOTOtWPuvIsYWsKNB3iDRe2ODyFkUeizP5KjV8NZoCh+nVQAhufCixTWT
	 yb/69RayScl7ad63OtSmeucwXouvSDgD5oYdSSung4GgFh12DcAajp9kmjlNcjVgFzwFk
	 YnFMDLaM2VzKMGgrkTswUacoaaOV1IW3yLSvqAFP8af7OECsjbZXe3petvOWhqsXWwacn
	 oMe+Kb84uQJpnnTDDl8wWXg8t+qfwj7qtMc/K4OF7T71/9i7O/ux9/F79PXr7mhSTI9S1
	 HcntUru1Ie07I4+gdUopk7TfopF9AGP2Jg7kSUACUBtCIQb/Xh9cDEQ83au7wHBJiIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kOdTL4mc;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5B01606A31F
	for <ntfs@lists.linux.dev>; Mon, 28 Dec 2026 05:31:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5B01606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kOdTL4mc
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce14d974ca7so1271537a12.0
        for <ntfs@lists.linux.dev>; Sun, 27 Dec 2026 21:31:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798435867; x=1799040667; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HPpF7nnR4BVrxQ9tOTgwdXc58tb3LcleMkWIVrd/Wr0=;
        b=kOdTL4mcGotcGCGcG1EUYaXxi93qiUwq/YbnR1mJ3STdtA2ZGabHhndQG/QRk/8slC
         UOy0Qd6GhHyNeDb7vQ3ODsmPS97ECNKqkEWtcwLYhxEVdp/Mznn/A8u2qPn2KrJ0ExpE
         FA+Bwol8omu3/xii1v6hvDmXpO/q8viFhWFkbS8bt97ZFjZ2SjQX99vKEsi3YUCjLjr7
         LECMS8N3HwgjPRfEBjVj1h+A1hcQTi+QGKXeUqhBECDLtTWJU3h9JHXRcETwxRccS/oX
         4jrG5eu8d7q+DbdHd2sftu2tzNj0I1QAg1qU49X9rtlfDYbXxmnLQ/DNHfqE2/L7+nh0
         wKFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798435867; x=1799040667;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HPpF7nnR4BVrxQ9tOTgwdXc58tb3LcleMkWIVrd/Wr0=;
        b=WQXJzqG2ewNkUopcMH2FditaIFXkMYDbwzC7levLIExJFfx8wfQ/owX9eLJ8WkST5f
         9tLaFBmWsoTDHtjkhGroEjW2fZXLVxhNYF6iPhM+VXrintnjrU8OsY5cUYaCjVHFSKcm
         +sczWJmiCs4QTy1rLDtCPMy4qqEz84q/bBbHv4gDN/nsks/0ZG1qBx2TrriFNgj4Q2NZ
         hxXUbBGCFfAmQertpsXS93+tNDHDmFnhjRSR+JgBzQegZqllPmgeMAhX6f5jFeEmUaGM
         fm8iTC+kZrCJDQBkaUcL8X7NQg72qheK8xtR6cWx3T2EYmP5IWqut0JMAH65tYadNOfo
         XKcQ==
X-Forwarded-Encrypted: i=1; AL+hErGmo2CDnO9ZQ4SvmFdIdtRbDz+2lah8jTx1r4yIQAJoZJSUv6nukXFHschOeM6W+fMd3Ciy@lists.linux.dev
X-Gm-Message-State: AB4q+uGr6/ix3RFUfzmowD5KlxG25BR/k6Xq9yHgP9tw9sI8kNpyeNv4
	oP86iOCqi5SpPdfrUe5ZgYiAYY26mr4QYg1/FK15o/pV2IUEYIztXwxG
X-Gm-Gg: AZFdTZfe3k17dDH336POCy6Imr5/FwHU+yP4gGXZsWPCgk2ThHI6EIylBifhWOXXi5z
	J24or5diVnTQVoBQ2DQzm5/yS2yd2GdzHmndNBQd1+5ZplB9UKn/HsHSK+15ou2QREH5R2XtfsP
	sqWM1f8xhonS6DfwfglHE36FT8vK214SteAxAYfYe7yI5pOqwV4bkkPnK5Mo5YoIB4qpdV6gxIz
	FvSdDESuLAhUXAPnp0oQ8xbQvRdjek1TUD7N4Wj1Ke0H7z75tnG5YtwvB9kYsP+8T3DrOUQ0kv1
	3TqfgqNM0wBy48Rv/rUCJgnGVAL3vKRVV3TmJ2Vcs2TBjPnPLX9jr8jlvFOXx3B/CBacLVYG2oW
	KLK7n+S7GBvhf8fpsXGYJJbtLTS7jP7THkY7pdlpsQq1x8Q3PpsIDAzKYQBci39Jh+B16GY/pKZ
	2v0DMSq+rkCa77e9M3QzVfwr8dpD4JLLzlPZXp+kwFMAL45uKQJFYtNXPrL42wBg/cCK1iU3aIq
	/p87pK9jZiQ9IMwSSp8AwqJ7VaLNtv11mHpbRCtTjK3dOSqtEQltm+IxO2APIQcBQ2ozm7IyuAG
	6pU6aldBwtEDtbkhhr77n6Qus0njgUFaCCQppCKTsy0kJGsQwZI2sF8v2LLx8SsAHJMypt0s2wO
	glARE
X-Received: by 2002:a17:90b:39cf:b0:3b3:ba43:54c3 with SMTP id 98e67ed59e1d1-3bbbb4672camr12814089a91.33.1798435867042;
        Sun, 27 Dec 2026 21:31:07 -0800 (PST)
Received: from localhost ([211.173.3.137])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm22322529a91.4.2026.12.27.21.31.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:31:06 -0800 (PST)
Date: Mon, 28 Dec 2026 14:31:03 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Wahid Khan <wahidzk0091@gmail.com>
Cc: linkinjeon@kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] ntfs: don't pin $DATA attribute inodes in
 ntfs_writepages()
Message-ID: <azH0F0eoiYTqOSq1@hyunchul-PC01>
References: <20261228005939.1991017-1-wahidzk0091@gmail.com>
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
In-Reply-To: <20261228005939.1991017-1-wahidzk0091@gmail.com>

Hi Wahid,

On Mon, Dec 28, 2026 at 06:29:39AM +0530, Wahid Khan wrote:
> ntfs_writepages() holds an extra inode reference while it submits bios,
> so that the final iput() of an unlinked inode cannot wait for writeback
> from inside that writeback.
> 
> A named stream inode is unhashed when the stream is removed. If that
> happens while the flusher writes the stream back, the iput() in
> ntfs_writepages() can be the last one. ntfs_drop_big_inode() does not
> keep an unhashed inode under I_SYNC, so it is evicted, and evict() waits
> for the writeback that this worker is running:
> 
>   INFO: task kworker/u16:1:48 blocked for more than 20 seconds.
>   Workqueue: writeback wb_workfn (flush-7:0)
>   Call Trace:
>    inode_wait_for_writeback+0x219/0x320
>    evict+0x2e1/0xa00
>    iput+0x680/0xb20
>    ntfs_writepages+0x2bf/0x350
>    do_writepages+0x234/0x560
>    __writeback_single_inode+0x128/0x1760
>    writeback_sb_inodes+0x6ce/0x18d0
>    wb_writeback+0x224/0x9c0
>    wb_workfn+0x126/0xc80
> 
> The flusher never returns and later sync() calls block behind it. An
> unprivileged user with write access to one file can trigger this with the
> default mount options by writing a stream with NTFS_IOC_STREAM_WRITE,
> calling sync() and removing it with NTFS_IOC_STREAM_REMOVE, in a loop.
> 
> Don't take the extra reference for $DATA attribute inodes. If the remover
> drops the last reference, evict() now waits in the remover's context and
> the flusher finishes the writeback. Base inodes and index allocation
> inodes keep the reference. A stream inode holds a reference on its base
> inode, so the base inode cannot lose its last one during stream writeback.
> 
> Tested on ntfs-next with KASAN and lockdep: the reproducer hangs within a
> minute without the patch and ran three times for 120 seconds with it, and
> once more with a 500 ms delay added after iomap_writepages(). A stress run
> mixing stream removal with create, write and unlink of plain files was
> clean. The hang also reproduces on v7.4.
> 
> Fixes: 77dc384207d5 ("ntfs: avoid self-deadlock during inode eviction")

I think the Fixes tag should be changed to the following, because
the issue was introduced since it.

Fixes: 48996054b706 ("ntfs: add named stream ioctls support")

Also, please update the Fixes tag in the patch below, as suggested by
Sashiko.

https://lore.kernel.org/ntfs/sashiko-outbox-289873@kernel.org/T/#t

--
Thanks,
Hyunchul Lee
