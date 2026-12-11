Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989093;
	b=QAiEzPbB+5gVMng8pp1n/S/M8yzMtFOm8LthAybPMAnInOV0gJXVQO6bC4Smcr/uvFCy
	 tVXmE6eBODE29dHfhp/x7la5N5rOTMoVyGglY4lMCUdPg0IplXZuw08t2e1XIjw03n37y
	 hdrFIJfrEzOoK2I3W5/LODCJNZcCJuh+03f2DnAWcotZtiMz2NRCSk9N+aYXhvIwKV2T0
	 SXZ2R+FVhRzJxu4p0h1JRJ7yombLPH6goD04qX55Yzy9AbggnZacN3ZbTv0LbXOb2JeJb
	 XSRCR/TNuJsYoAY5Zkj3CXf5EolXNCdDFzSj7FFBlJR0AKL0TDrYYcjB5d1GYm5kTEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989093;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fYd58xN1v//bopbHdgOgISQc5WCxbtfcfxbnesOmk4Y=;
	b=4BweTIlBkLpX5pIUyztENZbdSAFjUXpvGiKfY/4PliVTgp4osK3My3hceWOCQ3lW3s0i
	 5zKQtRDUdd8MhicGhqj51HLU2alFThvpaKxMZ5v4jGKxtkxPGbuv9ba0BEJ++CHIx6xB3
	 9D9r9JN4qqTZcws84W9m0mvwNC+8FaV+feBVMG4ipWysjG2F5FgBa0ptuEEhhiDIH3dnF
	 tPA9M1Q2m6uTFNxhWRTxPcwB3kfLKpvhaDPFP+KP344IeqBiblcTnWw1NGd0H4rHrrLE1
	 g8XCaRu3T1NbRXWBDMar6/6K9mCXMVAR06z9zjAp3azclSayktFP3ogpiAftS2sQo5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lAWGQm3v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ED7F606A325
	for <ntfs@lists.linux.dev>; Fri, 11 Dec 2026 11:38:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lAWGQm3v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C55BE1F00A06
	for <ntfs@lists.linux.dev>; Fri, 11 Dec 2026 11:38:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796989092;
	bh=fYd58xN1v//bopbHdgOgISQc5WCxbtfcfxbnesOmk4Y=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=lAWGQm3v3axXjPHmEpgJRPsIigmmqMSF0RW/Mr0o560DrZjX7ECYs+dKextWQZguk
	 dQKcNxR3NxFJlyn3BFKeRsXyZ9E9AnXmdTTXRk15GeCbFNmH6Qjz5H+HZi2R21k4qt
	 9TJhDKkDTAdOWbKRmo6FCbmfXyn0I+x5pXyZDdoR6owWarIGh7FNhZVXiNu5ADGIJA
	 MIFo8cgQhdKUSaXUqoNdYPO82UtE1f89QaNdhdgPWcPTZ+j6Q6Gv5ete6TkHoLqhu0
	 JjMEMK+AkW8AnpwkPTroVDOSZPPHlCYWtNohzuP7pMlnsdR3n2RHeyRC5FVdhiJWZW
	 H3aeYCLTTLKkw==
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c50aaad19fbso65588166b.0
        for <ntfs@lists.linux.dev>; Fri, 11 Dec 2026 03:38:12 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGmC4gMN8Ruxw9WJw9YUkr+A3Fz1cTrE9zsjbi5JuRpHUyXK7a7GInHP7EQMBjit5v720Gi@lists.linux.dev
X-Gm-Message-State: AB4q+uHkOpAXs6KL8Qg+NlMd225IzZgHf6X8fKoKYeX7WgksvrwC90xf
	ACAA46hDDaVIUIx0ZJbSqQpaWvvG4UaKXwtcj+iJvjgKFQRk+Q+QQXNqtT7pUIYaKQm31J/vNLJ
	rvvZrXbR24SVEvZQm8jMpae8WSkwh1hI=
X-Received: by 2002:a17:907:d092:b0:c50:5545:b66f with SMTP id
 a640c23a62f3a-c55d11558e5mr163997466b.23.1796989091455; Fri, 11 Dec 2026
 03:38:11 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210-ntfs-write-pagecache-extend-v2-0-3d196ecae3a0@proton.me>
In-Reply-To: <20261210-ntfs-write-pagecache-extend-v2-0-3d196ecae3a0@proton.me>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 11 Dec 2026 20:37:57 +0900
X-Gmail-Original-Message-ID: <CAKYAXd-0SFQMWEAiNT2qx0bv43WwQJyEW0VMaf6xFWi6tv9V3w@mail.gmail.com>
X-Gm-Features: Aa3M54rpPSzMVN9n_r4HOAUfsmaW_u9P-8eYmRcNErb35k-U9C2WQKoNriLeVGs
Message-ID: <CAKYAXd-0SFQMWEAiNT2qx0bv43WwQJyEW0VMaf6xFWi6tv9V3w@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] ntfs: zero the old end-of-file folio before the
 file grows
To: ernest.borowski.git@proton.me
Cc: Hyunchul Lee <hyc.lee@gmail.com>, Baolin Liu <liubaolin12138@163.com>, ntfs@lists.linux.dev, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 5:23=E2=80=AFAM Ernest Borowski via B4 Relay
<devnull+ernest.borowski.git.proton.me@kernel.org> wrote:
>
> A store through a shared mapping into the folio that holds the end
> of file can be lost, or bytes stored past the end of file can become
> file data, when the file grows. Writes, truncate, fallocate and
> the stream write ioctl raise i_size before they write-protect and zero
> that folio, or never write-protect it. Patch 1 fixes writes, and
> patch 2 fixes truncate, fallocate and the stream write ioctl. Under
> the invalidate lock, both write-protect the old end-of-file folio and
> zero it up to the new size or the end of the folio before the size goes
> up. They keep the lock until the size update and any zeroing that
> follows it are done, so a later store waits in ->page_mkwrite() until
> then.
>
> The reproducers are in https://github.com/xerrni/linux-ntfs:
> tests/eof_folio_race.sh, tests/mmap_eof_extend.sh and
> tests/mmap_store_after_extend.py. On ntfs-next they fail 48 of 101,
> 8 of 265 and 6 of 95 checks. With this series all pass.
>
> Changes in v2:
> - Write-protect and zero the old end-of-file folio before the size goes
>   up instead of unmapping it after the size change. v1 still lost
>   a store made through a writable PTE between the two size updates
>   of a write.
> - Hold the invalidate lock across both size updates of a write.
> - New patch 2 for truncate, fallocate and the stream write ioctl, which
>   had the same window. It removes ntfs_pagecache_extend().
> - Patch 1 now has Fixes: b041ca562526, the commit that started raising
>   the size before the copy.
> - Write-protecting avoids the read faults that the unmap of v1 caused
>   in other mappings. A 100-byte append to a file that is mapped and read
>   on another CPU takes about 800 ns, against about 650 ns without
>   the series and about 3800 ns with v1 (medians of 10 runs
>   on a non-debug kernel).
> - Link to v1: https://patch.msgid.link/20261209-ntfs-write-pagecache-exte=
nd-v1-1-d637b8a31106@proton.me
>
> ---
> Ernest Borowski (2):
>       ntfs: zero the old end-of-file folio before a write extends the fil=
e
>       ntfs: zero the old EOF folio in truncate, fallocate and stream writ=
es
Applied them to #ntfs-next.
Thanks!
