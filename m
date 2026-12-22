Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797900758;
	b=DNXkuybHp0Oqz8NTJphp7sKMUR2aKwr8TczhUudB4SQaFZujHmJ1tmaw3a1ei+Tde5yp
	 U66C2sDdkEmXx2W5niixFhmyKdst8ln8tFNoPidhcUQ2HB0SjYOPYB+Aqg8h1cPLYR8x8
	 nqGBZPCKHu4Wyl93bGvTWj2Vt+IxfVbYoePud8xptpWXQAM4hPbkcmsSXstC3Mf/uOU3V
	 pTSnpW0OOSlobpopeQkJW1pu1j3KmyCs7Xyx537A8BSvh0z25X6k2imrqAbLVzl5pS8Wr
	 iuxcFrYkJnAIPyVdTECoGKMSkcr6RBCBQtf46gXeMaV8jCZYrHlO6uxx+EYf2oqqXDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797900758;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CMOUNhqzkwma2i8nq0ruQ/RwdxTqOknlDZ/KyzT83ZQ=;
	b=JOfE73+AdfiK1lFwMiebFg02XujsdBATcfuFaUuMhXHdLAM6RORbNY2Xy63Z/BC8dz0B
	 iqPhyYI72dAML5fwEa0zrhvjvL+i9qxc2aeWFDbFZJIlESbp3QIMCcf+SHXCjevkXtF39
	 /wXAyTT6vTWEJWvKInqMlNHbGonIXakVOX5EYsBHaG6X/7YrUi3XADUWGqoaYYZJfOMK4
	 YzZ4CfzJtldBYbhHcvBWaN23pSpDVNvYtq25oGANWAPaDMoM/8yBe+xsbCAmk54+1v6H+
	 3E+tQs1P5V2rR6D7bVrwpTXMYVVFdIF+msjCXP1ZpI2NCRhyamM+aPxXntRwsQ/iMUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DE0Kda14;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27D7F606A31A
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 00:52:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DE0Kda14
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1C0E1F000D9;
	Tue, 22 Dec 2026 00:52:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797900757;
	bh=CMOUNhqzkwma2i8nq0ruQ/RwdxTqOknlDZ/KyzT83ZQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DE0Kda14VepoFgBll0VxCn3n6B2GNMKAEa7xqnudT7Vq0+bzf+Lsla4tbRpXh7vY0
	 tvp2ITVTOzNhHKu6/06JbXUT6GKj6lSgz7Y8kYDuoovJ9DO62ySlcA4PGxIx4zOZsf
	 Fg73INxyxZ5GMvvjpc8xOdoWtHycQW0h+J/xOsY0LzIjL2e1X0bviu/uJ0jhH1dcbc
	 zKvNHZHXvPfwqcrP8J8U8a6AEGOfFeAAJkChp5Uan3A3Zkrw2xzT+raxk9ZfUeLpJ0
	 igrBZeWK8nUbO+dMZ7AyRXKbhsjwZlTFFgfxpA5OJQQcbps//VZc8zqMJ9CtZNgXQC
	 uEoUuLY+cGsPQ==
Message-ID: <sashiko-outbox-283577@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 00/11] ntfs: compressed write fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261222-b4-ntfs-compress-fix-v6-0-3390e58438d8@proton.me>
References: <20261222-b4-ntfs-compress-fix-v6-0-3390e58438d8@proton.me>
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
Date: Tue, 22 Dec 2026 00:52:37 +0000

Sashiko has finished reviewing this 11-patch series:

- Patches 1-9: no issues found.
- Patch 10 ("ntfs: check that a one-cluster extent covers its att..."):
  2 potential issues (2 Medium)
- Patch 11 ("ntfs: reserve the clusters of a compression block be..."):
  2 potential issues (2 Medium)

Detailed reviews have been sent as separate replies to patches 10 and
11.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-ntfs-co=
mpress-fix-v6-0-3390e58438d8@proton.me
