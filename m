Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796759770;
	b=EVy56+aevarEqVT3U6oZLCrPKS9YbIhUFplD3dvNiCk90rj5/0i9eoiArv0A03C5plOe
	 NdZxEgHeyBxbt5zdBJFvHoQ7+gvmL0ug55vz/u0XymiWKG18nK7AbLtgkOy/4p5QE/nYm
	 hB4tS2ZR9byARR/cOKGEsjpn/z5qtjwzOPiN2ZZpd3cx5265ViVApU0oKRbzEaXUN1qCI
	 o3E9WdJDWkXDn9uf4QcR9+foKYN4ijzPeQS707NPSjqDACDxEqXVHGu2ZRBJUziLCh4fU
	 bBlJazekXBiqLXBCktQgJ3fv8ohz1HMPBnxo8GKk0aZGleGgPz3cLTvcqj2/dPAAxoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759770;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9EmBfof2KWJJUaEKpMYRVX3xQkUw2L5B7ug9T6vq2Hs=;
	b=tMPkMO28vh+s5Yco2TTAhxzxxAOAXOeAu/eBkyBfGV5GEwVmAE9N7CN4Gyi7cgBNWiNL
	 R2NA9tprOyAUSvL4MGy1FAXewXpKMWrQwRdCdE36XMufuCbGNrzwyUgA9CR9eZNlQPBxX
	 lcr3+jsbtCNVrrjivTDlrVE0HYwT9dgt/EMdJPltvN3zt6QlmI8neZE8dGnEpja3asvif
	 q2GtgcFykqfIIW7I49GJ0Ruw2BXfvYmz95MhHFHjpEmCZIfCu5nnOz/CDLSPEqJCXZdJe
	 hLnCQ1Q+fBkK70I+eyBwifX/dhGzrd9euXqaLq4SRGnI18QPjoiVwRB4VuKQvAcNuRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ip2cHasM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BADE2606A31D
	for <ntfs@lists.linux.dev>; Tue,  8 Dec 2026 19:56:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ip2cHasM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76A491F0092B;
	Tue,  8 Dec 2026 19:56:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796759770;
	bh=9EmBfof2KWJJUaEKpMYRVX3xQkUw2L5B7ug9T6vq2Hs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ip2cHasMHx+flckk0iI0PPDxqUE9vXlEQ6qUdmBNJy9kd9y6eTRE0jm1vuvcQfeh7
	 vjrJsbYxP0hf5kBoaDJXA5adnlMZ80FkWSjO45mzvICQkz9cLWO9PjrrDzuTf1Zcof
	 cA/JZAEkWVOGPvaLWc1OLGB7X0QrtJ7UifaQhkFVWWahZj+r58zN1IaUnfDm+2bt9+
	 J7rD3GwKaDuqrN89SHkgMIeghsSAc7YUlIIzWjevBHlA48rx4qfgu0fTReis54+xSb
	 P2lObK/7m4fL+k+GSXonr4Dd+7rRLA99GafosH2Mz8NZK5sbQDHqx8CZgI+FrDyY0l
	 zf0daSttHdPIA==
Message-ID: <sashiko-outbox-257369@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 00/17] ntfs: delayed allocation accounting and stale
 data fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261208-b4-ntfs-delalloc-fixes-v7-0-10746df5a0fa@proton.me>
References: <20261208-b4-ntfs-delalloc-fixes-v7-0-10746df5a0fa@proton.me>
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
Date: Tue, 08 Dec 2026 19:56:10 +0000

Sashiko has finished reviewing this 17-patch series:

- Patches 2-5, 7, 12, and 15: no issues found.
- Patch 1 ("iomap: punch out a run of clean blocks in one call"): 1
  potential issue (1 Low)
- Patch 6 ("ntfs: release the delalloc reservations of an evicte..."): 1
  potential issue (1 Medium)
- Patch 8 ("ntfs: punch out the delalloc reservation of a failed..."): 4
  potential issues (4 Medium)
- Patch 9 ("ntfs: zero new delalloc clusters even when writeback..."): 1
  potential issue (1 Medium)
- Patch 10 ("ntfs: zero the rest of a new cluster after a short b..."):
  1 potential issue (1 High)
- Patch 11 ("ntfs: revalidate a buffered write's mapping after it..."):
  2 potential issues (1 High, 1 Medium)
- Patch 13 ("ntfs: zero a write fault's new cluster before the ru..."):
  2 potential issues (2 Medium)
- Patch 14 ("ntfs: allocate delalloc clusters at writeback only f..."):
  6 potential issues (1 Critical, 1 High, 4 Medium)
- Patch 16 ("ntfs: write through the page cache when direct I/O h..."):
  3 potential issues (1 High, 2 Medium)
- Patch 17 ("ntfs: zero a partly initialized cluster before raisi..."):
  2 potential issues (1 High, 1 Medium)

Detailed reviews have been sent as separate replies to patches 1, 6,
8-11, 13, 14, 16, and 17.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-b4-ntfs-de=
lalloc-fixes-v7-0-10746df5a0fa@proton.me
