Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999639;
	b=Y3akkMb9dslie3YGdB4n8FInWY/1Q0E/QR3oNgkgMrSrgvinHlkoEEuSymOxz61dTzuI
	 LZ5x8zrlbtfRUm8qn+xWm86rQ6/uKz6gO2kNjrKJ0cbaOuqYvylENd4ftnamQ1LKZuOsU
	 KaOfct+QWNDZ7WrKn8laNScMAtlaWjr8AeDdntoIKqMRlml3Kjxen6/49qCk4DkAWNuFt
	 V/T7v5x8iRa6/pwYrePo/iSe1funTWV3SqyXR7A4pfxXiNZsUj6lzHk9ghwel39+eVqiy
	 rrvrTPWLXjbcxlKD3pzAJqJ7eVV2C8OVWS1aSD9t4gOy3hgi2y+HE20fiqzanh2Ssgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999639;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=y3qXbkVLRQOSjvzlNV7gZac/H3ciTCqTe0RWDci6sm0=;
	b=4E48+uZIRmOOEqESXGmrS7b/3gWVBFgVF5Rm/dTwocBzRO2Bsu0NaceJfVaD6ELl9JVF
	 3ArJkgPqp0BsFJI2hqBXrLv4PVJUe8Vo2WEmTjC1e2seD5JqWBNO8VIqgH+e1k90ForX2
	 zAfXHlWlBpBVEWm8k2d1n1OKRkrAK/gEwv5m4OQC7yuYM3QVaO/OM76PjOqbNKh4hmBQ/
	 Ms+nwZoIL7YF1BpmBIk6jmLlWKTQg2FUyMJAhq6BQ10N5WE38hE6iGuyHeGk8wHqnuuU2
	 RX+G1HZaHeOMq3QfxCxAVQUQhacC5w0j1Koc9FEIZre6zptmDCOEeqcewgq0kWr6vyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XUSCW/si";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B162A606A327
	for <ntfs@lists.linux.dev>; Fri, 11 Dec 2026 14:33:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XUSCW/si
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BA8F1F01562;
	Fri, 11 Dec 2026 14:33:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796999639;
	bh=y3qXbkVLRQOSjvzlNV7gZac/H3ciTCqTe0RWDci6sm0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XUSCW/siYaxRCdwnLyD7ClQNhhBmW3be0gCwJNAvBU4MLtKtFCJIyT863xiLou2Tz
	 MEJ+COB+WnSNyvRVwQ7N7oqzBuTmE6y/uJVG0x/ABJIB+AywByZ7HIo0/P+4bqHcpM
	 +vfRkRqFbDUO4yUZB+d/7FyldUALivjiBqEzaLoBUNq3K5Uszq0qqpn0R5ULKy3los
	 J2aCqspQAChE+eFzHjNvtVKuOqpWJ7I3BFCFEDkjsCh9ilxwo11aFkTvtOvjw7w6rR
	 1wJ+e3gqGX7qWx/n5Hi+0LYI0hSGIzYBZYCaGH5kZ7Ru69r64OfjS6fKF6IOZv8GE1
	 JjOiz/jg9xtAw==
Message-ID: <sashiko-outbox-263697@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ntfs: reload the extent inode array after retaking
 extent_lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joas Antonio dos Santos" <joasantonio108@gmail.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261211142232.51609-1-joasantonio108@gmail.com>
References: <20261211142232.51609-1-joasantonio108@gmail.com>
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
Date: Fri, 11 Dec 2026 14:33:59 +0000

> map_extent_mft_record() reads base_ni->ext.extent_ntfs_inos into
> extent_nis under extent_lock, drops the lock to allocate and map a new
> extent inode, and then retakes the lock to check whether another task
> attached the same extent in the meantime. That check still walks the
> extent_nis pointer read before the lock was dropped, up to the current
> nr_extents.
>=20
> If another task attached extents in between, the array may have been
> reallocated and the old one freed with kvfree(), or it may not have
> existed at all when nr_extents was 0, so the loop reads freed memory or
> dereferences NULL.
>=20
> Reload the array pointer after retaking the lock.
>=20
> Found by code review; build-tested only, not runtime-tested.
>=20
> Fixes: 115380f9a2f9 ("ntfs: update mft operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Joas Antonio dos Santos <joasantonio108@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211142232.5160=
9-1-joasantonio108@gmail.com?part=3D1
