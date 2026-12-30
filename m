Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655654;
	b=cPnL6Ty85GJFm4DAgvLLpKa/UTG3+vlyLMNkbIXMlCq7dweLnfOFYdMqS+/wcKga1O0e
	 glYsbtMyLU+iXP0eH5anF6mF4Ht1Grl52lSFahf9VFxOhsO33MNoiAqB4+VLcvrjeDNUA
	 XDoe8q9iQkWt31vf48TZeTE4F6/s3QzkiSpKbOb89RW2FIlySBNZiTwmXJR8nyWi2AZwc
	 yrS5jOXZUU99nIxmfXVcqlUa3riaqYJq+if5aGGcfOUmcCAom1qhqJstLyQMgxJbADuyA
	 3+i/+lybKK8xc5KCDoS8RVYS51xAVWoBc8QUbM2NA5t3Cfn8KSeaIB/2SDzIMmUUnoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655654;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cJ1pYhvIUVir9GECqGGXv7AZfTPzOeqb6FxKLV3svoQ=;
	b=MRkjdzDBROdSLec0sgOmmPlinpIOCk1d9R/S28ro2wMRRkE8YOUd1klSw9QKzWRL1DGg
	 cISlRb+LJ6pAOwoIHm8rvTO0rLzu/AVdiCI5bT04cBweEwRBy1rlxpGNDmNsmAkK80zlZ
	 xIGjRuaH4yF5cEGsgCFiWkGp/74GjsVqUdtUlRVskmnEKrZpn3sHRLOMZCzQ5x/6+hVJ0
	 QpeHuXTM/TdKO2s/TJrQfWA6n4uQHWQDK5alROLUN34LwapcNIr5AK7WnsAxdTnY+aO2r
	 TY1kopipntz4N/jOTglo/cl8sh8oigZtvNmuxFLELNVSIFvvEpF0NxDzqx1i7S13D1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AOvr7zK5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82D63606A31F
	for <ntfs@lists.linux.dev>; Wed, 30 Dec 2026 18:34:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AOvr7zK5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EB0A1F000CE;
	Wed, 30 Dec 2026 18:34:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798655654;
	bh=cJ1pYhvIUVir9GECqGGXv7AZfTPzOeqb6FxKLV3svoQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AOvr7zK5dIzL27Oj7GxI96IK2EWZUGat4It84qIpRHU1VfN2UHNJa8iqXbczm1bUv
	 mUo8plq24NZYhu4Utmsrr8UtyqXyHoPP1UwjYfjE8RJueueLTZ5MOWNOxDB/jbnEI8
	 TJE0uFrULWU7hGORhMAri4DRHno+HNJUIuIhcevb9mmTGn0Sn/NX+AfFFq1XC3wdhv
	 lTAJA5HQsEmavPGeCPniaX7hpwhLCyNaUZ/07ecff/OVwqx+gzZ9hg6I2v5ZsjZopG
	 VdmX0NEPjL6hu5WJ27osXpKt9hs5Dp8s0wMgy5/KgGZcBNZW+ky4AGZjtiBdSEZbSk
	 t3qncjeRSVjtw==
Message-ID: <sashiko-outbox-293192@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ntfs: write $Volume again if an error was recorded
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?WWFvcWkgR3VvIChOVFUgU2luZ2Fwb3JlKQ==?= <ianwalls0903@gmail.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261230182325.3011-1-ianwalls0903@gmail.com>
References: <20261230182325.3011-1-ianwalls0903@gmail.com>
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
Date: Wed, 30 Dec 2026 18:34:13 +0000

> If a write of the $Volume MFT record fails, VOLUME_IS_DIRTY can stay
> clear on disk until the volume is unmounted, although errors were
> recorded and the device works again. The unmount even logs
>=20
>   ntfs: (device dm-0): ntfs_put_super(): Volume has errors.  Leaving
>   volume marked dirty.  Run chkdsk.
>=20
> but the volume is clean on disk and nothing asks for chkdsk.
>=20
> The first modification sets VOLUME_IS_DIRTY in vol->vol_flags and marks
> the record dirty. write_mft_record_nolock() clears the dirty state of
> the record before the I/O and does not restore it if the I/O fails. All
> later calls of ntfs_sync_volume_dirty_state() find that the in-memory
> flags already have the requested value and return without marking the
> record dirty, so ntfs_sync_fs(), a remount and ntfs_put_super() have
> [ ... ]
> writes fail for a while.
>=20
> Fixes: 521978c4f444 ("ntfs: sync the volume dirty bit with the recorded e=
rror state")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yaoqi Guo (NTU Singapore) <ianwalls0903@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230182325.3011=
-1-ianwalls0903@gmail.com?part=3D1
