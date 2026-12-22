Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944192;
	b=NEh3HnWh2EeR7km5t8OVYpUnwUbhm/cIs8mSZOHbRHRbV1QPwrQlYed3zQiPO9oonlie
	 Zl4ar+qMX/eEdQtgx55aGytdYM9FXVa06TjY4sXbcRLIYvbGVHqW9OoGtLd0rjjUlV4vV
	 OBhgrYt7CjVQlZpMutLwVf1bvaK5bK/Ak3tNVp69pa9yB0AzHd2I3v8nUX8ZLfIXXZ70y
	 XU5elXRkz+kQFbxBmb5qUkVmkcCcRyfIQbSnDRXxI8a7lP0beO9/azVXXNWqUL7FzE05e
	 VXnpmq46dVrzLj/n7jqnC6v5uAIUUqtbnw5Tdx6rKdsBQByvRtIZKgwZWbQAMahgmxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944192;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=myJ5Uoj/bKRpjCIGejCdDxnd/bBaa4hhTigDsJSWqww=;
	b=fsta/3ueNEW+s0Q1PCwcA+E8fHuDFE8aZDsWOwNTEnoJoZlr8b3uDMVR5Nnd9mn8Jfbi
	 EZt9LUU01JguE1lTOX44KhzSpqyPVDSiR1j5+l/Rl3TRFaSVlgROfemF9dxh+Qq4rF82o
	 UJ1/QzVhO14STehcMmWitM/OW/4Id/9p+jijwzhsIxuLAXi2HU2s1+TIR2LATRF7Has7J
	 wSGmRwFsDE1QUy6ldIPNTogsL0Awrd/UvsnIQR1JOte+A8t7Acq8MWqkhh5nAvrE1shnE
	 G4FhH9SU7cihq+pTJSCJ7VXnOhVAXT47X4faEH+K1Rr5j/bA+N4xnDf4X8kxHxrOWUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fejtI2g8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91AC7606A31A
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 12:56:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fejtI2g8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6391B1F000D9;
	Tue, 22 Dec 2026 12:56:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797944192;
	bh=myJ5Uoj/bKRpjCIGejCdDxnd/bBaa4hhTigDsJSWqww=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fejtI2g8dAyssdyqQ76G+GkgxreVGEfyY6UhJ91ykL6qdtjklO0Exjg+aJreg6U3k
	 vsUejLuUlqk3Gd27Vp9oFw5fj4KnON+Ktm1rdgaAHcZuVliH+yHGlFSSKLI2AJ7tIi
	 vTtCHugCkAOmyqKOCfXGXWfEkgTCNw0x9CDEdcpmuFuP7bRBWNlb4dX+Qgh3kDx4GL
	 XgAFlQSC4Y4bzN0eYvG3jCPlqvRMeLk3pm75QuieYhfm+tXWIekz98R4a5zMQDRBRK
	 CHLO6Ubwiptv97DQgIf3Ac8/KMx3EJOsMOt5L+NR2eyzB1UOVn0sLVtHZTvHlzcH0P
	 yMw4QV3eeAldQ==
Message-ID: <sashiko-outbox-284325@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ntfs: write back the old mapping pairs when attribute
 expansion fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyungjae Lee" <holyting07@gmail.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261222123928.3102831-1-holyting07@gmail.com>
References: <20261222123928.3102831-1-holyting07@gmail.com>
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
Date: Tue, 22 Dec 2026 12:56:32 +0000

> When updating the mapping pairs for the new size fails,
> ntfs_non_resident_attr_expand() frees the new clusters, truncates the
> runlist and restores the old mapping pairs with
> __ntfs_attr_update_mapping_pairs(ni, 0, ni, true). The update fails with
> -ENOSPC on a full volume, for example when no MFT record is left for a
> new attribute extent.
>=20
> With defer_attrlist set, __ntfs_attr_update_mapping_pairs() returns
> -ENOSPC for an attribute of an inode that has an attribute list, but only
> after ntfs_attr_update_meta() has changed the attribute record. If the
> failed update had made the attribute sparse, the restore clears the
> sparse flag and moves name_offset and mapping_pairs_offset back by 8
> bytes, then returns without writing the mapping pairs.
> mapping_pairs_offset is left pointing at stale bytes, which are decoded
> as runs the next time the attribute is read from disk, so the attribute
> [ ... ]
>=20
> Fixes: 91709ba5d6d7 ("ntfs: protect runlist updates with the runlist lock=
")
> Cc: stable@vger.kernel.org
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Kyungjae Lee <holyting07@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222123928.3102=
831-1-holyting07@gmail.com?part=3D1
