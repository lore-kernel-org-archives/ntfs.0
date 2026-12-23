Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798039121;
	b=Cvl0kJiO+T8Q2eTx4a/h9WTw20FuZy8C99gBKfUErqDHoI9jtCDRw9Q8vUzn0B/vSvjB
	 BWcbgpi+9zxHQMqFDuliEAi52jctX1U8ITV79zuL7MvC+XsAiMXbi88BgF1TuLtp2QES1
	 lS9QCxQxItk74lSCRRURLA6YltmfbTT8trSu4xRMAWRlfJSlgjXitXCK9bDiWq3z2ZaPQ
	 VEBPWNnLdeBUH+7toTlbSw40V7ksgQNEHtV2ZrknvxCSOjdGZ8ZfPWzivTgwBHWqszl7Z
	 ZMvCe0qgHoVxDZ28dSrHav43bTJa/+kthDTDNqXzJFPDedY540uRx4aagHPvo29s6VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039121;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=dC0raiR93fz30uA3eCi98RvQAqvGu69VAbw3I538jNA=;
	b=nsWXYOg+o8IT+1aCAUDxixpE6LNz8dYWZkOfJsUKLjZkou/jiKhWJIAPdge2KKRGS5Zi
	 rC7CGodGDL4MDxHpezK7kSw3CcAleFGsAFzjNOWV2zs3wek8qkq8ncITNGXTGCX+G911A
	 BnCi11rojJXwUbUF0whP/cRTBMgaA4vilCDQwHmuB+/P/Lp7+KkbQ2tws6byX04hU1K7h
	 2tTeb2mK5TiyVm63DjMNCbc+zcxV6N+xUb6+DD+MAdog9XOCIvwEbjKDqaYLQYSBAPws4
	 4FCvqxHRF6wjbQAxMQR6AKGeErF4pjXGT9gGtsd/OE3MJG0an/ftLd3Vdb+5L26PwOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=GnSbsz7S;
	arc=none smtp.remote-ip=109.224.244.30
Received: from mail-24430.protonmail.ch (mail-24430.protonmail.ch [109.224.244.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22736606A31A
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 15:18:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22736606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=GnSbsz7S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798039109; x=1798298309;
	bh=dC0raiR93fz30uA3eCi98RvQAqvGu69VAbw3I538jNA=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=GnSbsz7SjGFSOTIea88r+ZPrKM3A0Prnpp3Uz8yaHoYNnDU0NmyFZIDCgXy+hqCqL
	 kL6Xnn8vBV7+rGayv5j3V1Ag48e7AagE4gmYhaT4uhAOIuD9laDKt3vDufNRJR+C1L
	 YlD1BR0iJlZsRXAb1mscw+GkUZls9GLGa6mzYrwIHhZB8OY7ryeyXil8o6sYCw5JgG
	 zw9FsxRz7MNVJ6sVGrPJJRJmhBoiN/EXeD0s4ok073hflpfcVPxS5+UPnHU9JEA72o
	 iS6Z3u/mgrkFFd969KDj7yaPnZPRWo5kjtLISW98obeS66qBAnFQHXX+fsncdQnyok
	 aHVdCcbS17qhQ==
Date: Wed, 23 Dec 2026 15:18:15 +0000
To: Kyungjae Lee <holyting07@gmail.com>
From: Ernest Borowski <ernest.borowski.git@proton.me>
Cc: linkinjeon@kernel.org, hyc.lee@gmail.com, liubaolin12138@163.com, liubaolin@kylinos.cn, ntfs@lists.linux.dev
Subject: Re: [PATCH v2] ntfs: remove the extents when collapse range frees all clusters
Message-ID: <179803908611.2900720.6184731945241155940.b4-reply@b4>
In-Reply-To: <20261223130936.350622-1-holyting07@gmail.com>
References: <20261223130936.350622-1-holyting07@gmail.com>
Feedback-ID: 236360163:user:proton
X-Pm-Message-ID: 60991074843b7f2a3296ab7bc35f31645fe5339c
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Kyungjae,

I ran into the same bug and tested your v2 on ntfs-next (ac9b790b8ed).
The fix works here.

The test collapses all of a file that has 2000 fragments, fills
the volume with a second file, deletes the first one and writes a third.
Without the patch, the third file overwrites 7.6 MB of the second one
with 4 KiB clusters, and ntfsck finds errors. With the patch the second
file keeps its data and ntfsck finds nothing, for clusters of 512 bytes,
4 KiB, 16 KiB and 64 KiB.

Tested-by: Ernest Borowski <ernest.borowski.git@proton.me>

Test:
https://github.com/xerrni/linux-ntfs/blob/master/tests/collapse_whole_fragm=
ented.sh
CI run without the patch:
https://github.com/xerrni/linux-ntfs/actions/runs/51359554710
CI run with the patch:
https://github.com/xerrni/linux-ntfs/actions/runs/51359548219

Thanks,
Ernest

