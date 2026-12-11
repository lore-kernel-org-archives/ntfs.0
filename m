Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998737;
	b=vbuRYiuzZs+Ja9N2trz/AOWyk2EvBwkoPG7+A3vcq1TlW5XlAJXbO74cLrR8da4jmrT0
	 HVxK/DxwM9qhAyRJL31ughm1X9KYar212AjflzcZDYBAJqMXgqbXdYuimPLqXYX4sBy/3
	 Vpx4J4uJ01BbPQWl9aSMz6kfdQf2saK6GP/Nq23G3G2IuGvdjbsbKSTAiau/1iBJA6yXX
	 tx25fTN6+GYhzQoLpnGiqIoNAo1aXDEEtPPWedEjy9XeEsc71vxXYLKXRYvX9X/BsgJpw
	 IHLwjZ75naJQxKw9AY6pNcHJccf0cHLPlewsxWlSiBiI9Cc05CdG2y4XZdRM7K2fsJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998737;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=X1oodnTmMTArf5HHPZ/iVStqBhVfVX1mELDqfk4yzRk=;
	b=nLuMMMxSFhgY691aryC/IzcEeYDLMLKr9rIFBSPXrRZmOo/bCv2AiArfIjaa6Ts3b91/
	 iEzYOt/MFIbzoQxn7rPTL1HohqlrBkjyZfYw9JnpkOKCxQP3imkbuS7i0edGGBG90pKip
	 yhsD+gri5L5ZKFv5SWwyIy4R8gyegyb3nu96DbR9NKZx2b+rqzblm3IBg+0gA6CZZ3rWk
	 pr/rhgquqpw7cpzyxtP4gruXPBpYCxq7YK9cIkSDqX9HBBnK8kEKTQ2r5a9k2Tq3J+SuI
	 4vHerAbWNl2kzdgF2+22Yt8ZyMqoifbQTMvY4zj9ocmCGSs3hlzpLoczU/Jnsuuw0LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iVoEupzT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6FFA606A327
	for <ntfs@lists.linux.dev>; Fri, 11 Dec 2026 14:18:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iVoEupzT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF6861F00A04;
	Fri, 11 Dec 2026 14:18:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998736;
	bh=X1oodnTmMTArf5HHPZ/iVStqBhVfVX1mELDqfk4yzRk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iVoEupzTqVLAVdqPMWFy69G+HX02KzpVkh4RuYBivcXKacZqctcGeDQ9ivelvavKg
	 7S7c8JRyeg19BOhJfdr7ONN7mt6TTKTzwkH6erTJmYHd3BkE0T9h/elA3rSfUSgaep
	 ah444+ynB7l9yX4BD91GODLDKjEaHPuoGmAKxzp0zhEnW+jz57hgvoWbxZv7jpVYfb
	 DVFrvH+asBreYs2YRuodL/Voh+vZN4H/scNKJEqkUgDiUVu8Rwg9fd/0A6k/Gltjb5
	 e/5yv259psu/h7OB0eNBg0ogDw86qm84gn2+/yiJQOT1+DaorCANF113lIDMOhp/A+
	 eU46BctGfgjCA==
Message-ID: <sashiko-outbox-263651@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 00/18] ntfs: delayed allocation accounting and stale
 data fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261211-b4-ntfs-delalloc-fixes-v8-0-41e2bcd7b099@proton.me>
References: <20261211-b4-ntfs-delalloc-fixes-v8-0-41e2bcd7b099@proton.me>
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
Date: Fri, 11 Dec 2026 14:18:56 +0000

Sashiko has finished reviewing this 18-patch series:

- Patches 1-5, 7, and 12: no issues found.
- Patch 6 ("ntfs: release the delalloc reservations of an evicte..."): 1
  potential issue (1 Medium)
- Patch 8 ("ntfs: punch out the delalloc reservation of a failed..."): 3
  potential issues (3 Medium)
- Patch 9 ("ntfs: zero new delalloc clusters even when writeback..."): 1
  potential issue (1 Medium)
- Patch 10 ("ntfs: zero the rest of a new cluster after a short b..."):
  2 potential issues (2 High)
- Patch 11 ("ntfs: revalidate a buffered write's mapping after it..."):
  2 potential issues (2 Medium)
- Patch 13 ("ntfs: zero a write fault's new cluster before the ru..."):
  2 potential issues (2 Medium)
- Patch 14 ("ntfs: allocate delalloc clusters at writeback only f..."):
  6 potential issues (2 Critical, 4 Medium)
- Patch 15 ("ntfs: keep the allocation of a named stream on the s..."):
  1 potential issue (1 Low)
- Patch 16 ("ntfs: write through the page cache when direct I/O h..."):
  4 potential issues (4 Medium)
- Patch 17 ("ntfs: zero a partly initialized cluster before raisi..."):
  2 potential issues (1 High, 1 Medium)
- Patch 18 ("ntfs: check and reserve free clusters in one step"): 4
  potential issues (1 High, 3 Medium)

Detailed reviews have been sent as separate replies to patches 6, 8-11,
and 13-18.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-ntfs-de=
lalloc-fixes-v8-0-41e2bcd7b099@proton.me
