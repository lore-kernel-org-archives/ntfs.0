Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.167.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797175530;
	b=o6tMOpHVB84EIhqGLcw9u3zD3rvD1VzPdEAKek+LHLdfaMwCo4jxiLWxfbCgjc9uXl6u
	 3l1huggwwvpXVayXL99aOOhFV2L19nFzG0ehRwjgsFfq3t9r05NxZ22ZFc5ywnh1rq8q7
	 Ao3K6I21efZecK9FVh3LwLzzVuWf4jdgEqWQYtGj2gQeHwCcX+iA2oEgQM9NlSdcJF2K4
	 zMuPgo+X5eL01mAiFoIRBz3aRl+8zpaSKaqRIKE+mJjh1pn4y4vo4wsCQIOJ1frsDKi71
	 KnKzWsxURK5BKZRBNTu1WcnxCJejEG/T8OYB8rfbrhHIt9RTEQhxrnIcfVRG1H/YToQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797175530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=OzxIcHvhJJF4UGpj3UJ2ZnPuKJNwU/PR41FuNXweyZM=;
	b=KM7tz0bPRE7NJN0k7UwdBxhvm45tr6lG1aeIqUu8SwHgiPc+3XqwZcVDijKK3uyYborB
	 JtU3YEFEjoo3PgRopmb5alFYTnFbsuysUy4jEwWKYN+C4wH1Zdvc6JNwCOA/yYOX5JJhR
	 oXPnBBCq6A8fcbq8pMCqJXY7Zhrvnq06Y9ApuTtBSFa7sBDTKpA+voAQlX5ECLpCdFaOu
	 KvEQOt+giuCJiobHcqj75Q76ePDQbf95mEHg6TMxah5v/n6SnZ79Tj9eSBvxUUGvsJbEC
	 BfnfyqCrVTmAzUCxvsRuDZfwfYSG3quteIZ1to8/M6DUZtOttiXr9zLS8TlTJgyyhHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=northecho.dev;
	spf=none smtp.mailfrom=northecho.dev;
	dkim=pass header.d=northecho-dev.20260707.gappssmtp.com header.i=@northecho-dev.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lXrnFwZZ;
	arc=fail smtp.remote-ip=209.85.167.175
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com [209.85.167.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A282E606A31D
	for <ntfs@lists.linux.dev>; Sun, 13 Dec 2026 15:25:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A282E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=northecho.dev
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=northecho.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=northecho-dev.20260707.gappssmtp.com header.i=@northecho-dev.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lXrnFwZZ
Received: by mail-oi1-f175.google.com with SMTP id 5614622812f47-4b2b01478d0so228884b6e.2
        for <ntfs@lists.linux.dev>; Sun, 13 Dec 2026 07:25:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797175528; cv=none;
        d=google.com; s=arc-20260327;
        b=EK7+GNmI8xqdLe5rMxEknDB+gVLvzW1A6Z8I8bgUnkvw+xJh3BUEakpAWwcRPV2rlC
         48zV6LPZVh15bccZBHBao3vP5QOAvTiMbd5FQIrGXnL3q4v+qW/Kab/YLeEK6ed/ZU5X
         yeD4nFdDxj29BmFF2N5wjmmKn08PQqgkIzFI/St+zsSXdqJpA2DTexsjd5d+0/lqFFUv
         iq0mo6XWYjbBRSV+Ta3x5ytLcPTMB/Kkcd4HBztz6Fdt3oexMghah1DCURd9rXMlPPp0
         AUKv6BxpTuD6O8APImqHXBkV7uPqlMoOv7vQrRAgJMvzAddcn79Y8mQLZjmeTKZQ52K4
         IYtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=OzxIcHvhJJF4UGpj3UJ2ZnPuKJNwU/PR41FuNXweyZM=;
        fh=Qw7Cxln05L0z/G4Tjdb5gXkOP+mSehQJYFI3m5I9Q/E=;
        b=MMNJcVnKs7RGomGAYoEAeS9fAklTQPoS+xwYx4EE1tLAYjwwLNHuMfW2RWbAUGQiu9
         24Q6vqyUfswkuCa/USwmB8oLaT77Lo77FoheRGjDhOf1ePL6eZDRQL3MnH4EGWaxUbOj
         xnF77ibk+LQXpk8JRVRbI7Zqm9geytd6YgTwBlhptFuJTceowxlQPa8ERXiC94dfDaHY
         JWh/2Hfu8ik4VQti45fJdKzFXmHLdVS0H1OXOb0WIZmqQQTzZjxhnaDgCIJgiLw0oNCm
         WLPstFDACjdxu7ifiiGOrMciOaGg+aq+8moU84p9X5zfZ4jxrTYjUCw0weEJlrOsKx8T
         iQVg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=northecho-dev.20260707.gappssmtp.com; s=20260707; t=1797175528; x=1797780328; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OzxIcHvhJJF4UGpj3UJ2ZnPuKJNwU/PR41FuNXweyZM=;
        b=lXrnFwZZzmIPSY0y/Jv7kvwBXkGfXj7tDiHBgNXw3Kfc9AJKzfLtFrycM0w2z7s5td
         OebbAObpolwS3aDyoc/uL+fPoUDVbJ191KWJJjSxHa2maYBUzc5i9v0ZYvMpJHlcFl8/
         EaKeG1lu8bbKwfFN89t0wKTeVr0cQpgk8lxcVS3H+0bC80vmgsTT5svwrAfHDibf7vNW
         3UiIFg1SCzS+SxR8M7ju0UrRKPO5C1oehrKaiNZarN6iSuSq4CvzwVBUJIk+FxLcnGFI
         yQ2/9jlQnPdPd/JAvAFVIUZfhFFJmoCZDPuSWMWRi8o81cK6m33Ac8UJnQuAIaH+VY2y
         3TIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797175528; x=1797780328;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OzxIcHvhJJF4UGpj3UJ2ZnPuKJNwU/PR41FuNXweyZM=;
        b=UQHCU7Ljz9Ow/dzDW7TTAHbP6n9R0jzyTJmEoTG3SkXbEIRjWMUyd39Ke6165DCTZG
         oqCtEAo+O1X2nNosWy0hDzaWMs3+IEwshIodoLxrV2IuT7JiRe4NyH2l6B0mTMx73BKT
         bYobWwX9CwbV/aWkGgYEIobn18ChYuwP/4D6mDB/2a2nkCJFiHFQlt9IRIcU9+ZcJmid
         LroUELlIj/r54QWdPskszbkoF2G53cYfNTGMuSkQd1liXI9GBa4VdMG4TTjxwJyQMAaD
         gYEdjHEG251lFdy0VvUErcp9R0ufS4ZMuF3+UqzgGNf/ZCTJnGtKbgPkdl2wxXAur07X
         QbpQ==
X-Forwarded-Encrypted: i=1; AL+hErHafZvzCp054N0EJtsrVYdZoLz3LyQOhYthRAVT0CnJyPXM25EeAkVz/NEVkisTCtcr+Kxc@lists.linux.dev
X-Gm-Message-State: APuU4Z9h+PPdwxwBz6FhHJ3pAITmbyepiKthhf/qdVMZnWjTAi9Ahegb
	3A5IP8UpxtBoBzkW3g3B5XapIn+IaFbOe76NXOIz6dgjy6WsC6fulIIgfaOYdddo8QyqdTXWfJK
	voucc8tyTPU74c7PnHkVlWGvbQwwKAxEmHaIsjcUToZY=
X-Gm-Gg: AZFdTZfZm4H4KEV0oG+6zLAbHyf1mschOkFkdK0HLCTO/YhQBKVW6QNHKMkDsD6gPEd
	mmvF5anuiTdhAV49ZQVaJl7QCjpCPOlayca4C2WW2V/d9AEg7me0mJcewtdWZ1wLBL/lJpKB4Qd
	QyNDhVs2xoTLY243l2Xng2HRv4b5NdO9JpUOpSZl6U5PBU57id1myMPtp5/QGObwK9vZKLnLLtE
	KZHsQO2/hSoUKYvbbo6LXYAeJ8uMmx2o9RcyWSSwujgyUF7l8cVXd8B4Sb/Lp25dyDUJ8Prto8R
	tf9ZfVUOXNZQbtpFSjKO6lCA6QKpilCVO5gEEPu62Z8L/Ly6+YletjailoJyuW4FAkSJP1wG38c
	gB7UGarLqu4OegTEC+d1ZqVGylHpu0c7pen279PMg4wICbBh0rLLF4Q5G
X-Received: by 2002:a05:6808:1a08:b0:574:6f37:6720 with SMTP id
 5614622812f47-57fe171554amr10698202b6e.2.1797175528572; Sun, 13 Dec 2026
 07:25:28 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261212-b4-ext4-eintr-v4-0-08bf52277046@northecho.dev>
 <20261212-b4-ext4-eintr-v4-3-08bf52277046@northecho.dev> <sashiko-outbox-266837@kernel.org>
In-Reply-To: <sashiko-outbox-266837@kernel.org>
From: Christopher Lusk <clusk@northecho.dev>
Date: Sun, 13 Dec 2026 10:25:17 -0500
X-Gm-Features: Aa3M54o8J2O8GprsNv5T81UR7N-KstPI2ReGpYCM969Uxjv9udVlBvNwpo52zBo
Message-ID: <CALgo1C8bp-fQrjqdJ-WUecztyA7T86N_+cuWwji1AdmzBeT3gw@mail.gmail.com>
Subject: Re: [PATCH RFC v4 3/3] iomap: don't stop zeroing for a fatal signal
To: sashiko-reviews@lists.linux.dev
Cc: Christian Brauner <brauner@kernel.org>, "Theodore Ts'o" <tytso@mit.edu>, 
	Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>, 
	Christoph Hellwig <hch@infradead.org>, Michal Hocko <mhocko@suse.com>, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Baokun Li <libaokun@linux.alibaba.com>, 
	Jan Kara <jack@suse.cz>, Ojaswin Mujoo <ojaswin@linux.ibm.com>, 
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, Zhang Yi <yi.zhang@huawei.com>, 
	Carlos Maiolino <cem@kernel.org>, Andreas Gruenbacher <agruenba@redhat.com>, 
	Sungjong Seo <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>, 
	Zhan Xusheng <zhanxusheng1024@gmail.com>, linux-ext4@vger.kernel.org, 
	linux-xfs@vger.kernel.org, linux-mm@kvack.org, gfs2@lists.linux.dev, 
	ntfs@lists.linux.dev, exfat@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	ntfs3@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Sun, Dec 13, 2026, sashiko-bot wrote:
> [Severity: High]
> Does skipping fatal_signal_pending() here regress unaligned hole punches
> in ntfs_fallocate() into an unkillable, arbitrarily large zeroing loop?

Yes. I missed this caller. On a sparse ntfs3 file with 640 MiB
allocated past the initialized size, a killed unaligned punch exits
3-4 ms after the kill without the series and 152-160 ms after it with
v4, having zeroed the whole range.

v5 will convert this call to iomap_zero_range_killable() in patch 2;
with that change the punch exits 4-6 ms after the kill.

> [Severity: Medium]
> Can this also make XFS realtime hole-punch zeroing unkillable across
> nearly 2 GiB of pagecache on bigrtalloc files?

It can, for up to two realtime extents. But xfs_free_file_space()
zeroes after it has unmapped the full extents, so stopping there
leaves the punch half done, like the other punch paths this series
leaves alone.

Carlos, Christoph: do you want that zeroing to stay killable?

> [Severity: Low]
> Should the Fixes tag cite d1908f52557b

I'd keep 68738d77ce86. Nothing I know of hits this before ext4 started
zeroing through iomap, and d1908f52557b would send the fix back to
v4.10.
