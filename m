Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797826269;
	b=OrNar/SqHSWrunAaaBYac9JZouecaGlak3ou1dvJ4dnUhBvTvjRsCKBOPprjdDIwQG4P
	 dJJBPSMzJJT497XEk8sVh32BMgzoi2kWhsOzxwMVI/9JoBvalyQdJiQHo6kmWgULX0zlw
	 XwJ7ZKA0/j3veuRL3X74ZRFTwhO1M+OfXLFNUe+sR2Gzl2I1GKBGEqV9O2rZCdTolAP/p
	 3hXfVP85ro8Ai6zY8jRJZAi4E7mtAJt4fiPnNrR81dPH6422N9z2TFKzEDWLxbdsdCJ7R
	 eOxpPn1TbXdvm9yqtMrfZ/jIcKALFdvHMqTZiV4VOoHmWQj35j4f2ghnJ/su12KsyhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797826269;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TYisIPQhTpY59KJ1QGrmKZ9j7q17Dtlexc6Yc8X7klk=;
	b=zHhGgaKKsgW141barXzobJjP+DN/PgHW2KOFS62w2gMZ1q8GCeSV+vEq9KMKgI/zLEbu
	 3mlPtq2u0wtzsLWp1iRJwcBwthFW242k+g96VMkBcmnj8L/2qcHyuJ+iB1U9p/v40D1Lb
	 pFzd8maxjRSdsIPNev9Eu3BWf8Z3ckp8MoehcsBn2Aw+8PjTrUvnwT5I3yUv2CcisIvD/
	 yF7KT/eOQ0QS6xiTw9Z3P9BiU4OHHVEDGDaqPJgcG1oWEfFW7tezQxKYwRzBhslzxg8QC
	 netEZQ083Ir5FSkkrbPscOFwa2UmzlQ1wJnq7N8VMzpvaJmo1C0M8Ko0IxyPaH3IKRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QfOIUOaP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC083606A31A
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 04:11:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QfOIUOaP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84B5A1F000D9;
	Mon, 21 Dec 2026 04:11:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797826269;
	bh=TYisIPQhTpY59KJ1QGrmKZ9j7q17Dtlexc6Yc8X7klk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QfOIUOaPpv70LvlpUjuLdg5VL/FNOWvNExyC09Kx8NMv6h+sCfEyGb9YjpaBvdOl2
	 xARCA4PDuT0ELA7+X20q/rDzUfCV0djsL6zSQwtsPn0cmH5Mj2NENHarIIh6FnCmce
	 yUttNCYIXMUV+bjkZZLCzTlNkbC2uTL93+qasyARsSiGVA+I6yhfJs/W4MKUgSWpPR
	 7adWipmnB2zvCOlD6I0ID8Jir4aEJWhTSVTuAkMpVIqWQpV9n9ojp1Ro0spii9mv+o
	 53cytq20sE25gbBU4a1LwSMu2mFoznuTRLX0Stv4HyL1yYhnRI2yd0TGdEBGgHDX+F
	 nkHcvzb0KgB9w==
Message-ID: <sashiko-outbox-280932@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 0/6] ntfs: synchronize the in-memory size handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongling Zeng" <zenghongling@kylinos.cn>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261221034158.102557-1-zenghongling@kylinos.cn>
References: <20261221034158.102557-1-zenghongling@kylinos.cn>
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
Date: Mon, 21 Dec 2026 04:11:09 +0000

Sashiko has finished reviewing this 6-patch series:

- Patches 3-6: no issues found.
- Patch 1 ("ntfs: roll back the size update when the attribute l..."): 1
  potential issue (1 Medium)
- Patch 2 ("ntfs: read initialized_size under size_lock in the i..."): 2
  potential issues (1 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 1 and 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221034158.1025=
57-1-zenghongling@kylinos.cn
