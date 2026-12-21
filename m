Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797849762;
	b=wI4c9aBvFLPD38ZHhpbME2Sonu87qYOE1hIg95aMhjprteEFmCpNPqXMXqADnSH9wlh2
	 NHhueIItLhm0vqQnbPhHuUveN7Le7gwMURuipnDQDqtWY/4esIuTnuXBRqCB6w+UihoNF
	 bdHxaYhKf+ZXrdvwJJLotEImVcFzbZZMNN8tGUxZZX7hD5XBjuuVB5iqL/GsDMG87gP9I
	 dGuBG5RomlYr255xYGTEvXOzDCBVZkvT7eWrTGrolo0nAnqbuCrw9beajJQtHJYa/G5eu
	 OsfDWhB2AGoW/RSReVu9CbqMN/8fl4B/NsRKr25xOP5V848Dls+xfIzlHLdmY3QvLKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849762;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=h6zWEVhxo8WzYthIRkayw+IYMwCoomDf+oyV+pZSlvQ=;
	b=eAktu2/kfAok8wHnb5YPwvGlkYeYF7Ow4cmpQZX3Dm2y4x9MCquDtTtjZ4K8MARh1bNj
	 pFZReEKc1PL9+t1tq+Q9p7mISW7EUlGjo9VUx/fJAMlm7VHPz9TGxcLGzm6gZ5adZVhsO
	 yNzrguEm+si/GPNIweuybk5opltfQeUZoEjnFPFBkb6aZ0/a3tT22GZvneY9/sx9Gq6Ii
	 e8wcViy44YEMNZzb+FNGlsVzqocoaSBS7xPmMohZhdH0IpzisqkdJLJgivoiy+E2nOoPs
	 /moZpDL7/y6b5jeM/nGy5vVJ3Kqu+eLZfv7OG3jsWiRSxzaFRINGZ1oYGgusbEZzrtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aRBfEUMF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85FD0606A31A
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 10:42:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aRBfEUMF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 484911F000D9;
	Mon, 21 Dec 2026 10:42:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797849762;
	bh=h6zWEVhxo8WzYthIRkayw+IYMwCoomDf+oyV+pZSlvQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aRBfEUMFLcXvWKGBrCQ6pYQLtmY2EA+Lfv+HvsfWbaU2Dv0ytSN8NkmJN6nogAG88
	 Io53K/W0t64BVjoVLwInU1ecu3/YA75N5lS0QSnI8Q7vAPyvrILK+KYOR98E27zAgj
	 YR4dDY/c6ddIlie4/IHJN58yASR04vUZufubfOHMJLOwXT7KsKR5Wn9CrmWk7Z6qT8
	 z/CYka4RcGTrJG5Ri9iT2lp+7XqJR4qIPDb2lxH0b21cBrmNRJQlYeD4n0vsG9dBSM
	 zyFaBFoiy7mBpFbAsN6EHeDKF6KfpN8VQyHVuCPAT1Ci8SFMbr5tEpeB5eIpeAeTe4
	 YmrWrQNhqkh4w==
Message-ID: <sashiko-outbox-281498@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 00/10] ntfs: add large folio support for ordinary
 files
Reply-To: sashiko-reviews@lists.linux.dev
To: baolin.liu@linux.dev
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261221100654.1774911-1-baolin.liu@linux.dev>
References: <20261221100654.1774911-1-baolin.liu@linux.dev>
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
Date: Mon, 21 Dec 2026 10:42:41 +0000

Sashiko has finished reviewing this 10-patch series:

- Patches 1-4 and 6-8: no issues found.
- Patch 5 ("ntfs: keep space for MFT growth during delayed alloc..."): 3
  potential issues (2 High, 1 Medium)
- Patch 9 ("ntfs: invalidate the page cache before fallocate cha..."): 2
  potential issues (2 Medium)
- Patch 10 ("ntfs: enable large folios for ordinary files"): 1 potential
  issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 5, 9, and
10.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221100654.1774=
911-1-baolin.liu@linux.dev
