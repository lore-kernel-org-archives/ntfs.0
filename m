Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045849;
	b=RrJQxAt7Ve+vHxB1pF9/EEU3/MJVRdWdTc2GOCXlgGim1zOOWh9fNCaMaz3Vz6qt/5lg
	 jOSiP4n05I+4USQAxgskJdeyxcIzOadgf2tQ+7YDkNLm+7t+DtRILNXHBbBAO6T47P7R7
	 Od+rMxQ3jkGaBUgSHM79WNJiMm91tdMmrGiXIZDW0mAKsZ5lzzoP1wXDpPQUaWEalMTHb
	 5jj1p2adG2ZxB+zOG8SluYr29Hlkw8sMab1sZh17JfeDdY6R/6oyr9OB7kjZK9EsfA0uS
	 /sVXt7V/tmE0ZRnwvO3xwBlORbCHCYG4SyhUFRDcGZTPKTlhWTq0Elozs6fm4mkTJQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045849;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8EvloH3TiTcY5L0pkLfCeQR/Yw2NHsexUZNqo5QWb6c=;
	b=vdwMymsPbvFRc2bNTXjOuF3Ye06dtuq88/SBUWhlzR1J0qDvCV3ialaD8HOGw5HAFXvn
	 4r8qBGugNL/b0LlfeVnV9lENgWZxN3HAYrKU9L+dkjaQFX4jb8WCWqEAhCZGiTQGg8HX4
	 PmALlNjEPEZqwEm5ii7CR7rI2AxHSdMCU+NV5xmNmP3aOxzq0wn4oG2wvt+dVvyetAp6q
	 LVK7TIGJ8y6y1bLeow6MEBB8O8Z21A5F0RRePNgEtilR+ivHXisnqFm0POfVulTbKD8vy
	 DfPUb7gp3fhNZOrVj0iv77TPE27ud0EvBWdGv1ZZhZY2upyCzZ9R9PH2oQ4QtB9EqOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jdIHdw36;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BECF606A31A
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 17:10:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jdIHdw36
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 670CF1F000D9;
	Wed, 23 Dec 2026 17:10:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798045849;
	bh=8EvloH3TiTcY5L0pkLfCeQR/Yw2NHsexUZNqo5QWb6c=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=jdIHdw3657C9Unt1I/K3e7ynQ5Z57zA6Dnl2OAP5XUOYWkvzJRfNlhkA9o8hbc3pm
	 bMuXjjP+XDbftq3FpWdDU07W1sjATphvearRAmBgzUumERYeQZbwwiN8bvg6JzJPmQ
	 lSTA+6x2vj3qlO1p6WAvex4MR5VEwH21gLRLF3Nf9/sJ1BFEIsXn3Nt5YV+d9mFXu0
	 iHszB1GGew5oY64bFX5d+xqi8k7NVLh3TndCxtDrF8sCyhkw3EnksH8oTVf70dISE0
	 UmkS1o+I/awkLG9wLMyrz8rp+WJTpbvBdrytH1kyeQ1B9KGGq9M+yo1eyx30LwoSB4
	 E0WtH9chw2SEw==
Message-ID: <sashiko-outbox-286457@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ntfs: check attribute header length before reading
 length
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruofan Zhu" <zhuzhuzhuzai@gmail.com>, ntfs@lists.linux.dev
In-Reply-To: <20261223170126.73790-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261223170126.73790-1-zhuruofan.zrf@alibaba-inc.com>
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
Date: Wed, 23 Dec 2026 17:10:49 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] ntfs: missing Fixes trailer for commit a198a0c4b898
- [Low] ntfs: commit message calls label do_next_attr_loop a function
--

commit ae63d54fedde8dfd5c507a53a21ac034b1e4ede8
Author: Ruofan Zhu <zhuzhuzhuzai@gmail.com>

> ntfs: check attribute header length before reading length
>
> do_next_attr_loop() only verifies that four bytes remain before reading
> a->type, then unconditionally reads a->length at offset 4.  A malformed
> attribute record with only four bytes left before bytes_in_use reaches
> past the end of the resident MFT record and triggers a slab-out-of-bounds
> read in ntfs_attr_lookup().

[Severity: Low]
do_next_attr_loop is a goto label inside ntfs_external_attr_find(), not
a function.  Naming ntfs_external_attr_find() here would make the
changelog accurate and easier to search.

>
> Require the full fixed attribute header (type and length) before reading
> a->length, while keeping the existing early AT_END handling.
>
> Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>

[Severity: Low]
This fixes the incomplete mft_free_len bounds check before reading
a->length in ntfs_external_attr_find().  Should this include:

  Fixes: a198a0c4b898 ("ntfs: add bound checking to ntfs_external_attr_find=
")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223170126.7379=
0-1-zhuruofan.zrf@alibaba-inc.com?part=3D1
