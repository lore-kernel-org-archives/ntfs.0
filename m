Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797362126;
	b=Yq12T4hLM0CqfPverJu7bfhq0Wm/xZ9Wa2VYyVpjvgSd57LBPpiIVuBEfQpNt7EreooM
	 MMw/lhosLJbiYnaQgtb7hEKbor856bapghOkiDKGhiJqW8DfciklRMslL+GbXvbMmYfM5
	 uADh5Y3BdtpVKVloSxkCSdBUA2vOFy96OiZSBxA1kvS2UpAuA+so8qVmXTrW7vRATjheA
	 FpG0U2mzv8y+f0VCE60D4WXpbzosQgJPgsXOovp/7cpFj2o4kg1URKYe/6se8ft4VWCKm
	 0kaUh47ekG68jE6QSSB4y0LffHMJwy7yhVj9OhUWvtuUCJEx224j8rhA5E1ztQAWR7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pQGBrP35PUGB6YLXWQQu5Q+UHwepgh9XAlAEZpm5wbs=;
	b=fB93SWaKm92vOADIFSTnVFN94ZIk4wNl8DrYHBAUgHtxSXlxoSUPuCXix4OWHEiBo4J0
	 m+6scDm8PpWn5gYTLqZh9FFJqDTdD5T/XgzeIzNfxGsIMhKceWR1T3Kf7MDycIbg8TgiF
	 NGS7PYylc4BZAder7zLFajjmRNL/0u+SdpV9yz14eyizAKn3Vpom/8AyJ4DvXnn36+jbL
	 nhAFGKBglMtO0aj1HMPPbaP90E8c/Q2t+Spgkvdi0KBg3AHE47x99ZGN6s0qKD7WXhDDa
	 4VNbKuL2eYuWNCAfM+W1Fs/zH1lfGNMAztT3kqdyf4kSN7JUb2X/n994C6BlvQGDTrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nif4SO5T;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60BF8606A31D
	for <ntfs@lists.linux.dev>; Tue, 15 Dec 2026 19:15:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60BF8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nif4SO5T
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-921e7e4b493so12079596d6.1
        for <ntfs@lists.linux.dev>; Tue, 15 Dec 2026 11:15:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797362125; x=1797966925; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pQGBrP35PUGB6YLXWQQu5Q+UHwepgh9XAlAEZpm5wbs=;
        b=Nif4SO5TMGRzeh+Vlr7WYum/8Hnu6Q1q2KeMRkIlPtED1K/uquwDzzUqv4PxpYi62L
         FUFTrEiVGzHeVX3/8+GPUGNiPWTqYzdoGLphEJsDl5BLnr/LkThHtv6vhXsePDgygjPZ
         T8sP+zl0nbkg6KSEnrVzngGfS+caZWjQJtb7xlaUCJH8nRpMNk7DK3+pzKpSPnMDO6Gw
         b+cLeiHztznLOwBFsEO+VL1k1grSAEiKq25MmD+ZaGYBKhVMtJ8+CzTi5q3WO/6OEC0i
         1Xy0xtOCzd/e3uBHj6bQAa2DqZxv3Eq3VV/QzaHglrkCAX3mJ5k1sXnbsUimxjAXF8GC
         487Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797362125; x=1797966925;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pQGBrP35PUGB6YLXWQQu5Q+UHwepgh9XAlAEZpm5wbs=;
        b=Qvo77t/v28mXzTEUBaM1CPN8hNLLHsUJCpRE/iZAE3NfJ4Og/uZp1vcPKM/8LHEFuJ
         3UQ0lYlzuajy1dkbVZ8M0pkNRrdwtuguDVLEKfO8+6uYJfr4FuNvVm1fyHDRF2VzbGJn
         BQWfvfO7/UfbUYE8w27NT78IEmrmiciBoL4Ww4GhgIg8aF04tcsGsdf8uacJXwxhcweN
         pAr8NRMlccBKJ/A9ZufktXR0hFLWXFjR70voxT6tUZP228S455Onm2SlSTWYGIPnfAFB
         S/tIIsaTglsBxJI8xlThWNL5LtHrcjllBz1wpnM9x76JXBJi0pNJ6Le1YGEu/vCo6KUj
         DFOg==
X-Forwarded-Encrypted: i=1; AL+hErHlGH+w5PPwSCZSuifnTOBebQsNHfRdNu+ADUkfF96hUpxN1Ag3eIY7sQkfuNdQzd39KHlA@lists.linux.dev
X-Gm-Message-State: AB4q+uGYXXupTNbBYI3NVDqQ2gSW5GoJut5xGctPJNFo7U0/QGrWjicY
	fUdUE2ZZZXn3sXYS7VIB1JaI5pfQRpKLZfYIClk2rM7omjuzCLn3fZRp
X-Gm-Gg: AZFdTZfW60AfLS8eDyX8y7xg+gpv3J4jqnyGRF7iiRN8gJRe1xlmEr44ADl/nvcRNVf
	vh1WW5e/Ge/SIx3OzFWBsQC7+2nD1OpNHLBXOKx2Z612pvHrlllq8Qnit5a4/BHPqTkVaJlQlOF
	6vVkhpR2velHAzNeWl1gdyZdswfwXTzQl31Mja6rFfkgpS4hUr1CA34Y6uDDfK1aZnbHNKjrZWh
	KvGJsKhcjwwTJUjKTrWdJk8hM6AQRrLwDbCaB3m2/+giaxY6hy/WGxLXtwxnVzxGDDj6cZN1rCK
	/Vte6XUSZ9f7trCkb4wOAjpwm3uqCHWVpBQ3KFP7WNOwaCIw8531WPCq61kCWHtvurQ7DRG1NZY
	gBpU0ToWDHBBDcLz/VKV8bH8n/I1rTn20wMGDn76Z/LIGTI+Lwge5h0E8jjFdZoCAAxtGIk+DEp
	ayzpftAsB7SM98IWCl+PE7Za2A+GkGvIr8fB8MCDT0ZWOpY2H1bc0P8CBqb6D5WvOiij5ThglhQ
	O7U1ZWsbm8JV+wLubu78KNSpKt7RWGbzViiPwUvAjTqd2kWiiZ9faYXtyWj9ci7fH9GYaZxOKz7
	J2jKjdekRZtEgHiq5cIbahoq9jPM7TYTFogA1so9OR9E51d3QzptR9uDyeiBN5eLvXOxUNeaG9Y
	Iy3MWRHD1fqWhhyf6AnCs9gWw40kFLRuqLapBDw==
X-Received: by 2002:a05:6214:4303:b0:921:d3ac:379e with SMTP id 6a1803df08f44-9243590f5c6mr3416496d6.58.1797362125173;
        Tue, 15 Dec 2026 11:15:25 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355be08asm1658486d6.2.2026.12.15.11.15.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 11:15:24 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: CharSyam <charsyam@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Baolin Liu <liubaolin12138@163.com>,
	ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ntfs: apply the mount options of a remount
Date: Tue, 15 Dec 2026 11:15:19 -0800
Message-Id: <20261215191519.97545-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <CAMrLSE5h5iNiLbpxj_t9gAaF3Q+4RbcHZy7djSGzUsk9iT9R_A@mail.gmail.com>
References: <20261214223409.44282-1-evanfengff@gmail.com> <CAMrLSE5h5iNiLbpxj_t9gAaF3Q+4RbcHZy7djSGzUsk9iT9R_A@mail.gmail.com>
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

Hi Daemyung,

On Tue, 15 Dec 2026 10:25:49 +0900, CharSyam wrote:
> I created a context with fspick(), remounted with uid=1000, then set
> gid=1001 in the saved context and applied it with fsconfig().
[...]
>     BUG: uid=1000 lost after stale context applied

Thanks for testing this. You are right: the context takes the options
of the volume when fspick() creates it, and ntfs_reconfigure() installs
the whole set, so a remount that is done in between is undone.

> Could the patch reject a context whose option snapshot has become
> stale?

I would rather not make a remount fail for that. I will send a v2 that
records which options the remount names and applies only those, as
ext4 does. A context then changes only what it names, and the uid=1000
of your example stays. Options that mount(8) read earlier and passes
again are still applied as given, as you say.

Thanks,
Yifan
