Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797812502;
	b=sdngzNS8Nq44bQKYfR26Z9y+5oeU2uWGzN5QJRTb/OA706Ks2ERlCMQKZtoF/Y4u/EYb
	 4CVYKwIQuPbDA16L3HOieo1MVieUCNaSk/Kf8n9GpDgLiPTg0enQJEVzfcoAFIE3fuqbT
	 EXEytMDi8iDfl4RU5GYocXqMfxZaU4ud6c9GaUz1474PwFvV2D2YxLrpt5sg8YA2a+Cfy
	 VoohjvFs84GBUihH+7c0COSrTX8qF2CMN/bEH9vBTNNo0R8KqYXj5GfU7eJy6oGi/jChy
	 54+IZDS4O2FWUFnhwkbNb7zjx+ZWsTwhJBjyoyff5nxtcVmvPc0c1jHR0+ElmvgwqTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797812502;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XjIE3uMuxfzDbQleraztK6gS3t98n9mJWOhSuma4r+c=;
	b=OhUK6+QLjUo5blE6GOWwmdq7GwpylX/NxxtPOykt23ed/BPOsWwUMCE2uF9ty/itqwLb
	 oejgCQskcFwwZdEi88T2GBwG5PeQ2iAGCb28g+ybA0h7I42tE26J6qi2cZC5Bf6GzAeOL
	 S4IN62Z3BgnaeELfgkUbYStrw5rJYfD2CxZDc8P6nb76Czq/KL/Cvk8lx8bsEGImpe4B/
	 u33HMxqdMl4kpPpcgR3kdh1Fc7yqtAQT6txh+eZct/D50Az96o/hBigtrC2/vIR3RgGmW
	 MLqg58BrMQYZqvxcRdPasbBHn7DeHD8GAlrL4OKXFsIKWXW4TBQoBIaUJICRBiqvgBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="last/t6v";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 839D4606A31A
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 00:21:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=last/t6v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14DE41F000DE;
	Mon, 21 Dec 2026 00:21:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797812502;
	bh=XjIE3uMuxfzDbQleraztK6gS3t98n9mJWOhSuma4r+c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=last/t6vCappIu9juB5NEA+ecgBU9c2q5hSBiudCblwM6KBAEgmPvTTwYk85a5kLp
	 W9fNOeqnkLoFSkYLb1likJjauT5IM4KOu2iMl1Sa+E9Nq6NEse8Kp6jeQYb+C2oNBT
	 FqdkaVcJ7Y5nQ2ztg5vzUsSiJ7X3HVVNatt6qRmC3PViwE2vmFjrLSMNCTpIROmR1n
	 QVCmf715SndcvuNQn+EaLucTfUlsFBMlfYJvgWNFjswchp4plFnkh9dkLf57AITbER
	 sdAOhyAiwXCutSbe5S1zG/pVkeiazQaepBbWXlo2WEgkF2oj/XqGxQD+2/F0e0c17U
	 x0RQF5kuCCh+w==
Message-ID: <sashiko-outbox-280745@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/3] ntfs: keep allocations under mrec_lock out of
 filesystem reclaim
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261221-ntfs-metadata-folio-nofs-v2-0-ca82a275acf3@proton.me>
References: <20261221-ntfs-metadata-folio-nofs-v2-0-ca82a275acf3@proton.me>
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
Date: Mon, 21 Dec 2026 00:21:41 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 1: no issues found.
- Patch 2 ("ntfs: keep attribute writes out of filesystem reclaim"): 1
  potential issue (1 Low)
- Patch 3 ("ntfs: keep readdir out of filesystem reclaim"): 2 potential
  issues (1 High, 1 Low)

Detailed reviews have been sent as separate replies to patches 2 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-ntfs-metad=
ata-folio-nofs-v2-0-ca82a275acf3@proton.me
