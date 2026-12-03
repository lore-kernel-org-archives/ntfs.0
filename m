Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796301841;
	b=TosRhdSmaQrMiIQj+CULvcU06y95NfkNbQ1kQQc0KmdBnMLwSKxh3HNGZh+t6DF9fr/Z
	 MnqC7sujVaD6nTNvFrvpzc2WqhnSd3e/1PcMJTx7yV0R3/QNJBHGdzYRpqD/5X6tUQYSy
	 EIUD2z/Mzgli4RgQ4jSJAP4xhaZ5HlSSlkHTGNJoKlupRfHjM6slRIiV9aukhXw8nTXZK
	 mM+vsXHcICvwY7Xh51d4XKoC9p2aiDcgLP/D1AdKUh5wySrXucuwYJlZiHF6k/e1uZqhd
	 bCOcYxweMMC46DZiv6nxXPnixGPAWTlQ7DXfrRyulq7jNosGlgw1rfwlEAk65b8cB9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796301841;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=f45BDWyS7gPnA15vPGylkJ8/074q2rGh5rxwJonFkUo=;
	b=qH6Y1JwFXuuwI2wJ8wpeFyJ9J/svpfECyJKyrqkBZC7ST2An93FHl6jy8SGCm4k3fLTw
	 Og8CVZrxZDkPHwygG3fwhMIdil80X1Xc8XQnitYO4GCaQFXhZ/izJu5o80wvVOlJVegKP
	 faYGMD7rMuCdQEW8dKcWhDwh86bk/CaNkZf0MRhu8plajgGYF7dt5d2RBCuiCIvXNJKHa
	 7NOzLdGDYND5yaZ+yig0NqLzN9ufQfFg/OlGIG9Es6Q8J2RX3fEVpTzqUZ5B8oUmjxH14
	 1hyA/bhdl1Ea23/v72kbdzGfXiTWaIwM8JCVE0aDOlwzrRvJWe1zdCNg+7NcqKN+9mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gNK9yYvf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3ABC606A322
	for <ntfs@lists.linux.dev>; Thu,  3 Dec 2026 12:44:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gNK9yYvf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 960131F00898
	for <ntfs@lists.linux.dev>; Thu,  3 Dec 2026 12:44:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796301840;
	bh=f45BDWyS7gPnA15vPGylkJ8/074q2rGh5rxwJonFkUo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=gNK9yYvf93db3j19hKfPwHf8oDONE5/3Nu6qj+AhHjIq9pbX5z/9Zd66R9wvMWpto
	 8CGubkgKMa+qYU7gMtzWNE5wL/hpsCBpRRFlmJqeYczK+Ju9kMUUgfQbsR5MW9vYt6
	 QABk/qPLP5oU30SYeoZwCrRjO+TABcqYoCjcYIuPqFf6hjvdBIRyF/bffW/NxmERBx
	 o8xFv01Yv0hLcwORBF1EroVTVXIjrQ0DUzrSNkQ1P9Y79eNyt4OsQZVimNB0stsrpE
	 wwaFADmSsfYiJHTr9EU+wemhU342qF3XqJMyhs8KVhuRCjpkeQM4VANVjhNhBY7AXQ
	 XIz1Q0R4Sefpw==
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso1482393a12.0
        for <ntfs@lists.linux.dev>; Thu, 03 Dec 2026 04:44:00 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEDAThObLyA7F0epbB6Vh++LYlHhG0p9ivmsFl5hQPd1c4Ios3UQYVF8WX0HIGpbUxEdw27@lists.linux.dev
X-Gm-Message-State: APuU4Z9G/GTjyf99T8lULqGIcs6cMQkE2zta0rwW9KQNZ/pTXvjrXQAF
	/vdCJ27RLeJ2uWrqYQhqLrCghlxdRT5g8+mwjySjFbg3+3MRxqvQJaLFqy/6+WQl5ea1esyUwaH
	0MiB8BDqVwiAahLvgpFW1hq+91YyjfRg=
X-Received: by 2002:a17:907:9688:b0:c4c:e91f:e1db with SMTP id
 a640c23a62f3a-c52490d461amr147287166b.25.1796301839204; Thu, 03 Dec 2026
 04:43:59 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261203091416.158729-1-koray.fra@gmail.com>
In-Reply-To: <20261203091416.158729-1-koray.fra@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Thu, 3 Dec 2026 21:43:47 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_npo_5bpT-THgj+srUOsaXvXHsaXro0QKvk7i=3Ym6Ug@mail.gmail.com>
X-Gm-Features: Aa3M54oEKiyJ5pRkmlP7eJS-J6VMbm9yPfS-zMrsxCtozUdzdNgDIde-ALODQgU
Message-ID: <CAKYAXd_npo_5bpT-THgj+srUOsaXvXHsaXro0QKvk7i=3Ym6Ug@mail.gmail.com>
Subject: Re: [PATCH] ntfs: fix negative timestamps corrupting stat output
To: koraynilay <koray.fra@gmail.com>
Cc: Hyunchul Lee <hyc.lee@gmail.com>, Baolin Liu <liubaolin12138@163.com>, ntfs@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 6:14=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> When reading a timestamp before epoch with sub-second precision, fs/ntfs
> converts it from on-disk NT format to Unix format without normalizing
> it, leading to the nanoseconds field being used as a negative number.
> This leads to a garbled stat command output and violates a struct
> timespec64 invariant, as documented in the set_normalized_timespec64()
> kernel-doc:
> [...]
>  * Note: The tv_nsec part is always in the range of 0 <=3D tv_nsec < NSEC=
_PER_SEC.
>  * For negative values only the tv_sec field is negative !
>  */
>
> To test, fstests' generic/815 can be used:
>
>   --- [...]/generic/815.out
>   +++ [...]/generic/815.out.bad
>   @ -1,3 +1,3 @
>    QA output created by 815
>    1960-01-01 01:01:01.123456700 +0000
>   -1960-01-01 01:01:01.123456700 +0000
>   +1960-01-01 01:01:02.()*+,--00 +0000
>
> Fix this by using set_normalized_timespec64() in ntfs2utc().
>
> Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
> Cc: stable@vger.kernel.org
> Signed-off-by: koraynilay <koray.fra@gmail.com>
Applied it with Baolin's tags to #ntfs-next.
Thanks!
