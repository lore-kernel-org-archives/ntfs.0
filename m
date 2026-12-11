Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953520;
	b=KQHC9awYppC4fElfMHZKjbNoUbIrZO/AKri3czTtpYsJ3DaZu7734mBlvSmt/s+IpCsk
	 zE9AyqKhtR2P43kl5Tb+kdVAouMRYQufpk/lFdWMMi6CDcrvfBWhekoNZSXREeQhUpzVv
	 gPvZLuHrJwJF6F/9dfQApTs7H3MWRkN1hltzqG+OaYq6JnrkyJ3lJOA3dIfqCnFj7ADA0
	 69VWsuf5QgE+onEmTMFegYUREDBgGFWkk66BhBtaCr2zLDxa6eu7dBPp1N2q2OWsXU5Y5
	 YKGqWp6O15YX4f47e7KMExSMponFu0b2XFB6oevvBhQklDktRF/v6VSo6FaLwOT+AJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953520;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ICuFWq0hvjDiurYHTWEBfK8ZDAK7cQgLLQLEhGGtkrg=;
	b=2yqKKq6xn2XFtXxHRyLPDqgFAlnbm7jXLDSC4izTPBBm7b0pFO8lsg42YrRozo8EZnJi
	 ZXUH2yHOPLpUNFhjd16Uris7pbsZJ9XfCqf5MIUN4QZp7QfMcRMlQnWNGwjg8FDyFmfF3
	 gG8EnH58xWO+I+lJylEaHombRqoDXkK+1fd7lU/yTExqVgF4AH4E4Y2vRSB5o8Sx56xYN
	 mJoHKzGGQuegNfOFQHvZNmZHwzTCZSjybD1BORgejs+gQDZQ5tiZo9/rOvU2OPaxfml8S
	 9R6NP5LMqrGCU5SFgS14v1i6vFbmkCad0U3wQBgjp54MkviMtYZBjlZ17QBFew6mVvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S5ibNWHG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6004606A32F
	for <ntfs@lists.linux.dev>; Fri, 11 Dec 2026 01:45:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S5ibNWHG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 930FB1F00A10
	for <ntfs@lists.linux.dev>; Fri, 11 Dec 2026 01:45:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796953520;
	bh=ICuFWq0hvjDiurYHTWEBfK8ZDAK7cQgLLQLEhGGtkrg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=S5ibNWHGpgnNa4McsoVj5ZETPHLbqlkG6D9uCNDi/pKuUNyWEDH3zHi5A/Kg4nCAt
	 dktlvtKE6k3uz6CXEudUHBPjuMtijXAZ6X6CGm3GZtKLNzh5XZc1ai6FWgbBlkkA0h
	 /eZ1IKcTRudUvzo60DjEdw2XfGAiPXG6zWfUUgzFh3pZ5U5zmAAyODIBpN17bJw5Bg
	 hlfPBuf3Y60X7BFjIZERCS12bfd/nRjTD/JdxqqS5ISCV/5kl88L81xw5I7x53Il/F
	 4Q1Xnpy3cQfyghAHrCP5WrJHNUp+xQxgMWlSerPVxEtnveaM/PZhbsIZ51EO05Kt+P
	 ZpxJSsIn2lsSw==
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c52640e8b95so93636966b.1
        for <ntfs@lists.linux.dev>; Thu, 10 Dec 2026 17:45:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEtbMDJmoLkBfdMuEbjkMuPEfPUF2eUtZpfqcRnq4Jh7K+84KLTjdmQamGds5v7utSlcTPS@lists.linux.dev
X-Gm-Message-State: AB4q+uFAB/dpRm3hJOieBLysk4ajSL28Tc9iyOejOtuJDBfbX6Z7uKC5
	esN8ZbzeYpqrDiPh+ZY+C0FI/yQG3q2dBZLWUL2pICu1IoAhCTddOGul8pyn3T7wwj5QheN6iaP
	2yi+9Io9ThD9a3B5PiSMkKlnTtO8QbZs=
X-Received: by 2002:a17:907:2d0d:b0:c50:4b7a:de71 with SMTP id
 a640c23a62f3a-c55d118648emr59656266b.28.1796953519230; Thu, 10 Dec 2026
 17:45:19 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210-b4-ntfs-compress-fix-v1-0-e47c6b90a93d@proton.me>
 <20261210-b4-ntfs-compress-fix-v1-4-e47c6b90a93d@proton.me> <179695136536.1302860.3681054584904657198.b4-reply@b4>
In-Reply-To: <179695136536.1302860.3681054584904657198.b4-reply@b4>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 11 Dec 2026 10:45:05 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8wtKny+tWse3n31=YX5UBzHF+ivwsDMyC2o+vnWhmaAw@mail.gmail.com>
X-Gm-Features: Aa3M54o9NZu_-_mSK3HTQqEkZ5QSBVi6Kt6eWTAuDucfQcp98OC8N2RaF3OuKLY
Message-ID: <CAKYAXd8wtKny+tWse3n31=YX5UBzHF+ivwsDMyC2o+vnWhmaAw@mail.gmail.com>
Subject: Re: [PATCH 4/5] ntfs: do not consume delalloc reservations for
 compressed writes
To: Ernest Borowski <ernest.borowski.git@proton.me>
Cc: Hyunchul Lee <hyc.lee@gmail.com>, Baolin Liu <liubaolin12138@163.com>, ntfs@lists.linux.dev, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 10:09=E2=80=AFAM Ernest Borowski
<ernest.borowski.git@proton.me> wrote:
>
> Hi Baolin,
>
> This patch makes the same change as patch 7 of your large folio series
> [1], which you posted a week before this series. I missed it when
> I checked the list before sending, sorry about that. The reproducer [2]
> gives the same result with your patch alone on ntfs-next as with this
> one. In both cases the compressed write no longer takes clusters
> reserved for a buffered write.
>
> Since it fixes a bug in released kernels and your v2 is waiting
> on my delalloc series, I would like to put your patch 7 first
> in v2 of this series, with you as the author, and drop my patch 4. Your
> patch applies to ntfs-next as it is, and my current patch 1 (patch 2
> in v2) then only moves the fixed call into ntfs_cb_cluster_alloc().
> I would leave your code and commit message unchanged and only add Cc:
> stable@vger.kernel.org and my Signed-off-by. You could then drop it from
> your v2. Is that OK with you, unless Namjae prefers to pick your patch
> directly?
That=E2=80=99s fine with me.
Thanks!

>
> [1] https://lore.kernel.org/all/20261203040352.1161120-8-liubaolin12138@1=
63.com/
> [2] https://github.com/xerrni/linux-ntfs/blob/03b1e1d92c03/tests/ntfs_com=
pressed_write_errors.sh
>
> Thanks,
> Ernest
>
>
