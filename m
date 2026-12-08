Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722440;
	b=mQE9CnRlTrd3UFIy3pBDwiwtgqx1uATls3sigewFIikRXbbGHYZrG7CVhgOs4HVXDaDQ
	 Q2aEb/2dfwqYputmTKviuoaMWeZ06RvviCEokF7wg8qfD7RLJVLnTT49JaYRb4+SCmyEV
	 BJ2X11oqh6wxbWimA+59CIcI4xDP1SiAw4bGAiKkWGmMN2Ip/F2Cp+8tsctY1/iV87r1c
	 DE7dOuHR3Mw2QYVadTqxD3Uy6vWe8fbhCU6aUXSy5msZc2FJ0uLUuvx35pgSR/DcIiDrs
	 vuzCQrDszzik2MnVmc2gkZ3+cETyRMkeVi2g9slVlxkUz6w9DIk6rAjLm6oIQGuHtGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722440;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/v6GwWkFkZvf2EGrjoMrfTM6HkhQ2ICgg3x3tfBNAgk=;
	b=5FKgSliJ1UYt/S3XkW8E+vodeYLvcKRZyK23IMbyJbYutqHTPbCXg8rcu1/u1kSm9q9/
	 kESbWHAV+I4EnaVyUl6QBfFwv/FgNgVO6Lxvt7dV4IgA0kbT5dyVhi6OqsxK6qu7O90pZ
	 wTVQyHFJTVA2rq/V7IUBvrgFrP48Ay7VZTfBNfMudw46XtiohBhREhbf4P0Umw0WBWSYi
	 EweAV7cgJpZ+8kB0iQZupzz07BaIwatch+hf46kn2MKPta0qlwOMTzonHxhMbhqq5xHEC
	 Cmmmb0YlwsYSNIfHE/L6IX7jC4V5bVZ+lX0MdAkJT/z0yOWjsr+BTJsdai2kRU9vC1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dYaAwwYs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FBB6606A31D
	for <ntfs@lists.linux.dev>; Tue,  8 Dec 2026 09:33:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dYaAwwYs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AF361F00936;
	Tue,  8 Dec 2026 09:33:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796722439;
	bh=/v6GwWkFkZvf2EGrjoMrfTM6HkhQ2ICgg3x3tfBNAgk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dYaAwwYsviWmMlwq2qryk6UaGNOLerAb0t6+VKoua212Rx6k18CIPiRlgKUAaB1aQ
	 GGG1A8ojJ0z/EfZ2Zt5mVX4kZfeWPi1lc9jLuyKLX8kt1UabxBDDzEIan0XnaZO+mH
	 w5I6HLns28GxB40mXKctE37jAx+adhYMhfnWSmvv1MmQYH8Q//0nIfbvwg312G2LD5
	 ZHKvp6uoqSppVuPB09mXYA2F8yT5F5gsIlkxEd5LKLnfzErTW8+DK4lWYZAawKqfU0
	 PQwaYBG8qNl5vLBibc3bdhu8goFp3Fusz3wxikvD3JaGWjY7NasznDO1MlH9siDCBR
	 B01X55O9fa8NA==
Message-ID: <sashiko-outbox-256095@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7.3.y] ntfs: don't let a fatal signal interrupt metadata
 reads
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yue Yang" <xkeyc@qq.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <tencent_0065434C62D14462BAC9C03174415B09810A@qq.com>
References: <2026120847-matchbook-myth-1700@gregkh>
 <tencent_0065434C62D14462BAC9C03174415B09810A@qq.com>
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
Date: Tue, 08 Dec 2026 09:33:58 +0000

> [ Upstream commit 136760737a7659518e5aaa17b2630246ad0b7f33 ]
>=20
> read_mapping_folio() returns -EINTR when the caller has a fatal signal
> pending while it waits for the read it submitted. ntfs reads its metadata
> through it and treats the failure as a volume error, so killing a task
> that waits on a metadata read turns the volume read-only with
> errors=3Dremount-ro. A read that is part of an update also stops the upda=
te
> half way: killing an rm can leave clusters allocated in $Bitmap, an MFT
> record in use without a directory entry, or a directory index with
> entries that point to freed records. Killing a mount makes it fail with
> bogus $AttrDef and $UpCase errors, or leaves the volume mounted read-only
> with a bogus $MFTMirr or $BadClus error.
>=20
> Add ntfs_read_metadata_folio(), which waits for the read uninterruptibly,
> and use it for metadata reads. Named stream contents, compressed data and
> [ ... ]
>   Drop the ntfs_bitmap_check_used() hunk, and call
>   ntfs_read_metadata_folio() unconditionally in ntfs_inode_attr_pread()
>   and __ntfs_inode_non_resident_attr_pwrite(), whose 7.3.y callers only
>   read metadata. ]
> Signed-off-by: Yue Yang <xkeyc@qq.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_0065434C62D=
14462BAC9C03174415B09810A@qq.com?part=3D1
