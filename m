Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618876;
	b=w96/mIJDS0eact/GyDIB8/WZhcbkInZK18OcXSRskyKhaAKoI6SSqVG6dMJcMIc9mWgX
	 DsmGiWbFnmFulmyJO3dcKMDlp62hx3RUbtJ/J1bhKrYdLcN3FNoj9yFOIUr6E5LA0QFEv
	 f46r5vJH6ljxRotNNSoio4UTz0RCe33c7PBDLoysuiVbWqCr0XXLcxXlSn0gQ30durCMM
	 OpJmTgTipb0WWuttRZFVp7sDv0Nr0sMqNh/b/uHrQ6nxtIDHVXMnM9agHnmx8ks+eEM9l
	 UiSfV3Kpm/djO1XkyWlNwC7Zf1kf700TIw3oIZW5wRgs7xLPS4+kEab444ivkLkMbxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618876;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Sy/ZKkyZZbJW75R6PfzYy2eee6Z0EJ3JuNYwuqJByxY=;
	b=5l0dYh0/lHAN9O+dw9KYGRCtBu2FkkBIBsFOWG99/dVLD4jM1+5vw/8H2O3R0Q/ZgfHj
	 l8khAI+CoDi5Inv/Ew5m360kMWQPq5K277WzjRJ7YOeavLLtomO7BVKU02Z3KNRZFB4QG
	 YQErkyLJkfEvx2cY8OF1oNvF7edlfoEAyjeFRpwQW209f19vJ1o8us+KE/n5yfT+GbRFX
	 c6HUNWOmgpE10p/HSPDQMCSaJupLLpAEDnvRoYSK+7r0nesGqS6TsIlbk0I3/2KULZ3Rl
	 930iFb8a6ry9QUJQEgeqiCsN1YrOzeXSzbn2uG2wuhNKhgd1kndF8oeCMBR7ioyGGUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ONUTGkMt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEDF9606A31F
	for <ntfs@lists.linux.dev>; Wed, 30 Dec 2026 08:21:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ONUTGkMt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4269C1F000D9;
	Wed, 30 Dec 2026 08:21:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798618876;
	bh=Sy/ZKkyZZbJW75R6PfzYy2eee6Z0EJ3JuNYwuqJByxY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ONUTGkMtr0oRLYzkrU8hOfSMB1NyE4cjnaZx9ZzuuMDnF0h8mdXoaru6Ca5yDdzO4
	 nv4Q3fzRwcWp9myZxptILwgKFA0ObcIUs6vWs8xVkY6vcvYvxguRNKNkCiXCdgWReB
	 W4+kqGbf1SZmsU1096em4/1A2ij5/t+GTl4TQquAGuHDa+z4cmZ5mYh+RjOoU8ykZS
	 v78jwq3LJUD/QZF4kU6697d6po1/Rvb3ILRjbCsgVJH4XiR/HUxJsRMHD1HRAfxbnE
	 q3dPTUVm5hLNxHhuav9Iyf2lLuF7t2Fzze7TNtrr05oPudt7UkWoRwIlMmFjV9GNYK
	 WL+jd/pJ+QjEw==
Message-ID: <sashiko-outbox-292473@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/5] ntfs: publish the in-memory sizes under
 size_lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongling Zeng" <zenghongling@kylinos.cn>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261230080824.95984-1-zenghongling@kylinos.cn>
References: <20261230080824.95984-1-zenghongling@kylinos.cn>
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
Date: Wed, 30 Dec 2026 08:21:15 +0000

Sashiko has finished reviewing this 5-patch series:

- Patches 2-5: no issues found.
- Patch 1 ("ntfs: read initialized_size under size_lock in the i..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230080824.9598=
4-1-zenghongling@kylinos.cn
