Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796978524;
	b=k5U7N+dG1j9knGY2pf+wYYgQn/1JenY34rNu2Eb4S3aVeYgkLd0nGwE5mwoZDgSFVRRj
	 5p/UgQIWlmUxe0IOoxfPNEmezyy1R5xlgTJhqs1UaEyzdmEoOI4CuimT98Cro9LNb1wcl
	 sNuJMl/84jPv/4mlIk+U/HqC0w7ZdLmM9zGcxeuwaL3qMRiw9Fjq797WP73BwiIbYYF9j
	 z2CsKPlxGellC3K69ICbMz3rU5aT2+3j46zzw0IH6FyWbecj+nqjmoLqtg2OT6lnfdK9s
	 OyQ9j48M4dXi5vzN0YyZs9VugB/S35ZaWtt5pCKYmOPVmw0se7ToSwcVNVhvmcSRxbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978524;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=mZrL62unBADyQmEnTGnv7fS7WJgogGOGKXZmtxB2w40=;
	b=Fb5PyJAhi8i3/nTargcSsPI5ylf/twNIC3ajDTDdrCo9RTkrqeurxuA5N6uBw+LQ3z0/
	 G3QjlJoKTw7rBKCKJDycd6Olp07VZug6V5yNIFSOeae7SnyFpqW7ncW4pLslkOWAOZ9h4
	 m4WRKrQ5tCh7A4zCIhe527K2CAKgbsWZ8nYXj88WKMUvQlc5Nq4getf8j3q2aWBu9COmO
	 9G67B4yFold25qIrX1XkzNyS7FJCY7tBHFbak59IbZ0Z2+1bfkYlzYIKwPG+ZO88FfWsf
	 qyEq8Onj8bFSH1R00Ot1ig9sw3yhcH1x0y2pWynoiBG9Xamx4EPxuLInE/uo9r0P9+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=vSwkZ0qb;
	arc=none smtp.remote-ip=185.70.43.167
Received: from mail-43167.protonmail.ch (mail-43167.protonmail.ch [185.70.43.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC47C606A684
	for <ntfs@lists.linux.dev>; Fri, 11 Dec 2026 08:42:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC47C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=vSwkZ0qb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796978521; x=1797237721;
	bh=mZrL62unBADyQmEnTGnv7fS7WJgogGOGKXZmtxB2w40=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=vSwkZ0qb4YMaSDiHAzWES0bMfO+NBk405Tfg5RZr2Ogx5NpKho9SV3j2C1tU9bdRf
	 4bYWd0dMxrEacGRgjWGo5OZrs7b+QvzuPUrt7crZkUkVdaQAnOOqKaVGnueyEbVt0o
	 UlYDx0ZVU7j7e1Pn44T7WeGI9E5xVSL5cNcJ/behi3V2FJcgR2jD93EuVVSOhoo+NQ
	 zLQkz09qe9g6zVMoBvn/SPllyhLc3cGtxi5PZN4WKh6iH8U6L9O/tnY0GvB/lzUmQc
	 cnz5KamWs5aak3fVr2xmh6FqOcL7roH9cikRyMIEhKVHz3aTxMHg0rfhlntVSTyYrr
	 OlNV/WtrKOPJw==
Date: Fri, 11 Dec 2026 08:41:51 +0000
To: Ernest Borowski <ernest.borowski.git@proton.me>
From: Ernest Borowski <ernest.borowski.git@proton.me>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, Baolin Liu <liubaolin12138@163.com>, Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, stable@vger.kernel.org, Baolin Liu <liubaolin@kylinos.cn>
Subject: Re: [PATCH v8 11/18] ntfs: revalidate a buffered write's mapping after its clusters were allocated
Message-ID: <179697849678.2672791.17424891578865067847.b4-reply@b4>
In-Reply-To: <20261211-b4-ntfs-delalloc-fixes-v8-11-41e2bcd7b099@proton.me>
References: <20261211-b4-ntfs-delalloc-fixes-v8-0-41e2bcd7b099@proton.me> <20261211-b4-ntfs-delalloc-fixes-v8-11-41e2bcd7b099@proton.me>
Feedback-ID: 236360163:user:proton
X-Pm-Message-ID: d0a36861abb3676d4707a845227b288871c1c8a1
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

This patch still carries your Reviewed-by from v4, even though
v8 changed the code. I should have dropped the tag.

In v8, ntfs_read_iomap_begin_non_resident() sets a validity cookie
on the delalloc mapping that iomap_zero_range() writes through.
If writeback allocates the cluster and reclaim drops the folio before
it is zeroed, ntfs_iomap_valid() catches the stale mapping, and iomap
retries the zeroing. That is the change listed for patch 11
in the v8 cover letter.

Could you take another look at v8 of this patch? Until you confirm it,
please treat the tag as dropped. I will remove it in v9 unless you do.

Thanks,
Ernest

