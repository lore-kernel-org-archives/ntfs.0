Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046057;
	b=2VTmATknnzSXLFI/WL0Ysb2PFxo39/nAGyTadCGgI4o0JTWHnNzgYqkl85WCgfR7mzhn
	 OSAqlbqiE7mV5dUvo+6O1Yg2rU/w3/PfHi1by5w4to3dvYJ75p9BLz6as1PrH53kDACMC
	 kJngXE0afGrAaBUhyIF9ECwi+MI9LSgZg+apWb1yJOD0P0nJsnwmggMC0gXurzoRuOVZg
	 EJwOMKCOajBwmOInKTHccD82G9CAD5MJZ8YrkxxMyL0tUSuegMcD+rv1rBQ9fLCq6U4JR
	 zB1L+6bxRTQiPlceT8JBBqz0uXz9JskqTCpncu8By6RGk+StomV6lIdfjhNyb7oTuDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046057;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EA+W0/7GwAOASqhjMOJV7U0sJRQKmY+nUjz5pOu8oIk=;
	b=j4un3c6/lM/F82vc/vn2hdbgR90uyXIoHKP3JPAdI9HAek7p9tNfQYZqTsoPzcsG7YdN
	 SBWbMf7HyEmWlOxsgjOBLVeVY7HIIGfP24qkoXF0CR2L+uUbpp0XIGxDOmnoXc8ORUIr1
	 /oL8hKQznSSDCwveS6SNZnP671kG+HK+bivqvsv0U7zRVhNVhQqII2hCJYdE6z99KK/CT
	 etJ9pF/wtBHqCkBHa0/1C+jQ+gBqgEky+IhWS5aapkGg7K+huzP1hWaA10/yzUQG4K+St
	 z/nCYc96p0xlmwgleGaajxqPRIYIzGRmWdyu9aMT/GaycqFgG3J2nZxRjHn4yMT9g/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JfWzxkxU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 210BC606A31A
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 17:14:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JfWzxkxU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEDFC1F000DA;
	Wed, 23 Dec 2026 17:14:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798046057;
	bh=EA+W0/7GwAOASqhjMOJV7U0sJRQKmY+nUjz5pOu8oIk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=JfWzxkxUuuo8ks3+DJHvYKGLz7LSQ8i5roRJWw0Dnl7xAkRzZm/PaV6vVgmDGwAWF
	 9XodvAGx8VXPDW7NBv5Uq2N0reni0U+KZRi4HaNA2ktJHvvM5rM2CBnzLHFj2rYfn/
	 1bIV9pqpwKOf3GJmsMVAk3+y8HCaBVbmhrjj7gIDdB4sONU2evpcT/QeMZQPvuuJF9
	 Rg9aVeDuYBIlof1L5RMWToFtWf7YFk+S8iX5dFUxoinHFw+Wc9gQDzrC4lfrQejkPv
	 UtZmmpe3ePhzu4PzI2G2b4IaFqEto5uwoHAH02cQ1qp5FECd717Q+Ja5IsEgEfwPmE
	 JuGkH9OtgW6Vw==
Message-ID: <sashiko-outbox-286462@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ntfs: validate index END entries and node VCNs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruofan Zhu" <zhuzhuzhuzai@gmail.com>, ntfs@lists.linux.dev
In-Reply-To: <20261223170138.74510-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261223170138.74510-1-zhuruofan.zrf@alibaba-inc.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 17:14:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ntfs: missing Fixes trailer in bug-fix commit message
--

commit d60378d0b4a58e63abbd3b58efc6f64aee2461ce
Author: Ruofan Zhu <zhuzhuzhuzai@gmail.com>

> ntfs: validate index END entries and node VCNs
>
> Malformed index entries can have the INDEX_ENTRY_END flag without
> INDEX_ENTRY_NODE, or lack a valid child VCN.  Index validation breaks
> out as soon as it sees an END entry, and the removal and reparent paths
> then read or write a VCN through such entries, which can read or
> overwrite adjacent index record bytes.
>
> Require END entries in internal index blocks to carry a child pointer,
> and validate the node flag and VCN before using an entry as a node in
> ntfs_ih_reparent_end() and ntfs_index_rm_node().
>
> Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>

[Severity: Low]
This looks like a bug fix for unvalidated VCN access in
ntfs_ih_reparent_end() and ntfs_index_rm_node().  Should this include:

  Fixes: 0a8ac0c1fa0b ("ntfs: update directory operations")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223170138.7451=
0-1-zhuruofan.zrf@alibaba-inc.com?part=3D1
