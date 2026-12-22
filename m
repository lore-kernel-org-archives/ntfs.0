Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938960;
	b=4jrXIMOUx5r+uTjZdU3nkNYwfPQVe9Qv51K8ud3D2HzzptYwJTLWTCAsalNKtqzaF5S4
	 Wp2Xes3Ms29smsx5shaU/7soXvZcpbNxII4Y0/Rj1PbabMq+BErYhNt8R0zfsGr8uJZ2s
	 RNcnI6y5P2npccBXc16sUv360Z/8ZQDuWx8iIQ/lWi8aWZGzVf+uFTfiCiCmI6BxJXHeG
	 KR7KFMh11AhjEnDcllR6vA//QLaHNn/3vlFUe4TA3NpQRGtUeV5a08Foa8lpAcKWXOtl7
	 O7Jxm+VWZ/MCnoHiFr7TVa1F4kpoVeFzJNihUyxb1J90uY4XVVuSB2nYcEA7+P7a+bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938960;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ujgGTWNXlOPC9wxynVY0q39dtDLow14ckHj6WH3o6r4=;
	b=Ldf3bFVtIr8w0e7ykN0U6E9cJBh69eChunuy80GN2I37udMTAfCy6KuIqdHozw17w7nL
	 e5xNm3/L95x6cy+lkEP5UDM3DXnsqXu3eIwsNFBAqvUrXC8B2Np38EPU6VbNUglliLVrC
	 /H0SZ4W8HMMl+VQf1aAqey6/n1qe0kD5kq+nKq0csVHThgZCsGAESKMFjy1sECGiL7mBe
	 NAmU9EdR4ppcRwO4P3glRVvWMjIat4CxNIF0ecKDP6gCHTXo+GfWIoWE5amAX9cagXxLI
	 uI5KFKtnl19dgw4F90JRUsHWrx5cAXA1Nx/DsyOE+4dpUO+dsrSOCCujGvqpzBfFf5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZNO+UQPi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A029606A31A
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 11:29:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZNO+UQPi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8A251F000D9;
	Tue, 22 Dec 2026 11:29:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797938960;
	bh=ujgGTWNXlOPC9wxynVY0q39dtDLow14ckHj6WH3o6r4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZNO+UQPiJVra2FHf3VXkyOZZ/Y4RJpnlNFpoU325dCch3dCm1FL8kKDkgQ6fjeeIz
	 ETB6NzP9OWsrgCPB6zx3m0W5PFpGdyeYOPgON/gaa20de7qjiQwDASFEmDr22ujavj
	 enPegk7jQ6+LJY+xFGYTG3v05a8juqYg8ojANqazr/ekIkgYfLNU3jwNmMNruepaBL
	 i1y1La4UGrC536tWQ+SzcmAsEeVBestFIkOKb1uk1tz5OWEfmXuP9FtQfM1akDXTAP
	 qnJeA+3myJoz3Gcnlm4HFHYbzbMmutRdCWu9ySJLMxDVHfpKrOfeSmOJAvw65vfVDw
	 +s5CVz3eKO4Ow==
Message-ID: <sashiko-outbox-284197@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ntfs: remove the extents when collapse range frees all
 clusters
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyungjae Lee" <holyting07@gmail.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261222111540.3098627-1-holyting07@gmail.com>
References: <20261222111540.3098627-1-holyting07@gmail.com>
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
Date: Tue, 22 Dec 2026 11:29:19 +0000

> When FALLOC_FL_COLLAPSE_RANGE removes every cluster of a non-resident
> attribute, ntfs_non_resident_attr_collapse_range() skips the mapping
> pairs update because allocated_size is 0, makes the first extent
> resident with ntfs_attr_make_resident() and frees the collapsed
> clusters. ntfs_attr_make_resident() converts only that record. If the
> attribute has more than one extent, the other extent records and their
> attribute list entries stay, with mapping pairs that still describe
> the freed clusters. Once those clusters are allocated again, two
> records claim them, and deleting the file frees them while they are
> in use.
>=20
> Write the mapping pairs also when no clusters are left, as
> ntfs_non_resident_attr_shrink() does before it makes an attribute
> truncated to zero resident. This removes the extent records that are
> no longer needed.
>=20
> The problem was found with an AI assistant using a stress test, and
> the fix and this changelog were written with the same assistant.
> Tested under QEMU on x86_64 with KASAN and lockdep: with the change,
> collapsing a whole file with five extents leaves only the first
> extent, now resident, and no clusters mapped by a record but free in
> $Bitmap; collapses of part of a file, of a sparse file and of a file
> with one extent give the same results as before.
>=20
> Fixes: 495e90fa3348 ("ntfs: update attrib operations")
> Cc: stable@vger.kernel.org
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Kyungjae Lee <holyting07@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222111540.3098=
627-1-holyting07@gmail.com?part=3D1
