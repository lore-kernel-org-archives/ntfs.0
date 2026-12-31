Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798744967;
	b=gyYTUnbhkTMedzlRC2Axj8RoY7fM7mggfBUzaqlYNGsEds2/kPeQIDTrWBdMbx8tWzKP
	 mQQQIBhxhcjJ3oVKmLKHMPnP/t1BAd8NKK49ATNs8Zub+tYy0AsaVZfdtCU/9jtAYNqcy
	 gb/SxRsZNizu054zP0710TGavE/iCi4LuuFFU7vWOtqEaBh4bi82U/raVFTRz4DeFGgbd
	 VLWcd58yQSAKOEX67tJizpuhALMDxSjQajarSgmrdIyc8G2Be1vuII2CGhp9APTuwo0CE
	 xdL1UC6QnmyyMyOsSunP09ndAvMltw2kKLY1k8US1EDskFGweM/zT6p1CdUPfipBI6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798744967;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=tLzX8EHgis7sYgX/GMjiTJhsBznf6PWP+1FVHmpOaIE=;
	b=hMa95z+7VSB7EmDN4qDCpjsRM5w25sYQsGnfURQhKGEvxqeWV0ZC0Nnb5q30fyOHhYfR
	 OmS/OL20P50fX0N4KuBqeJsc5dEuKqcCPgoj8xwlPBIhmBxoQR/C2cbMUz62jNMO75aa/
	 224IrVLfW71J3/k/Gsop9MaagJFDBvsfCS43OPdlOPONHM8yuaNqYwriCPh9k9DxNs9ug
	 Mjo8PqPuYn9Btu6hwkhA2uzKEE2e+o6P9qAUBdPYmS4xw0cKUz0qKrUCUMZjb9E2HWG0F
	 JsZLAz4z49BxC03xLJnvCxnJpLARDQZ9yvXzg19pHk7Iyg1JgtxFFMYfCXCfTZZ2BPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=uQiotnM+;
	arc=none smtp.remote-ip=185.70.43.25
Received: from mail-4325.protonmail.ch (mail-4325.protonmail.ch [185.70.43.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFAAB606A696
	for <ntfs@lists.linux.dev>; Thu, 31 Dec 2026 19:22:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFAAB606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=uQiotnM+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798744963; x=1799004163;
	bh=tLzX8EHgis7sYgX/GMjiTJhsBznf6PWP+1FVHmpOaIE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=uQiotnM+F9ywUyGvqj53md/mqWLDTM12AI+8cvDmK7+S5TYpkoPtM7hw+5XvizyY5
	 OrLAj3YaYbmcGI4Ttz6F+t+1l0pAL8PTb6TdyLFp8zVwluZON45pWrozmyiq612nfY
	 I+pXV+MhIJBzrmOg1q/1YTHW3MiGGs55jvqOjHE+WQAdJA1bTgSvuWn9F9aeYi1X9O
	 eGs5C0/AT8nuIEyqN4aBStSGqvz8Jhx0+8UIpTIG/sOeP6EsOwpdNMEeOmWHX+usi/
	 rfeHm3nuzD3VA1M9+hdYnb5ywhQ5rksY4vh0n4eXM1T3Jd3dfmLa6W0MDCvVGcGBX1
	 vI/jb5QxY9WCg==
Date: Thu, 31 Dec 2026 19:22:39 +0000
To: liubaolin <liubaolin12138@163.com>
From: Ernest Borowski <ernest.borowski.git@proton.me>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, ntfs@lists.linux.dev
Subject: Re: [PATCH v7 5/9] ntfs: do not hold mrec_lock while readdir copies names to user space
Message-ID: <179874495252.2735906.5058969008349557273.b4-reply@b4>
In-Reply-To: <b5b77f63-67d4-4aff-9b29-5e4f45732273@163.com>
References: <20261222-ntfs-metadata-folio-nofs-v7-0-7b0302ea8641@proton.me> <20261222-ntfs-metadata-folio-nofs-v7-5-7b0302ea8641@proton.me> <b5b77f63-67d4-4aff-9b29-5e4f45732273@163.com>
Feedback-ID: 236360163:user:proton
X-Pm-Message-ID: 3a553c8d0fb7cb38dcf3128dff0e6b7e8e008101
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

Hi Baolin,

thanks for testing. You are right, v7 was written before that change.
I have just sent v8. It mentions the page fault only for v7.4 and older,
and gives another reason: to get the d_type of a reparse point,
ntfs_filldir() opens its inode with the mrec_lock of the directory held.
If that inode is being evicted with a dirty mft record and file name,
the eviction waits for the same mrec_lock in ntfs_inode_sync_filename(),
and neither goes on. I found this by reading the code and have no test
for it. As you say, actors that allocate do not run under the lock any
more either, and the message now says so.

An actor that does not sleep does not help there, because ntfs_iget()
is what waits. So a path for actor->atomic would still have to drop
the lock for reparse points. For the other entries it would save
the cost of the buffer. With the buffer, 20000 cached names take 2.7 ms
instead of 2.3 ms when the user buffer has 32 KiB, and 3.8 ms instead
of 3.3 ms with 4 KiB.

I kept one path in v8, as this is a fix and v7.4 and older do not have
that flag. I can send the atomic case as a patch on top. Would that
be fine with you?

Thanks,
Ernest

