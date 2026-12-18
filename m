Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797565507;
	b=l3+azfsdumeuwQcbDuiOqAQ8iFSBveCkH7u+m841gwo2A/9+hqEuewFgHaP8Qi2z9qdW
	 5IeavlLxQabr17Uw/ozEy9CXIN5AEAMaQJzswxdfuwQyVqx6Kd6s77bXgaUpvi6NtwxyW
	 fU2W+ERSX48moXq74k9RljJ8Iygci4HsCWmi70V2FQl+K4WofmML/rusHdfd1L5fYEbBN
	 ZwEdBVdl3HjWR0RGV0TYb248WMMy579a1g7zyLgyHknR08Ng/USWNCBEqE5kWQcrA/0Bz
	 0F9NKoLksu7jdtqW5/t5a3N3fjPNZIsFzkr02t+w0uE311BJdt2ODqR+DQ0KwovrlsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797565507;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BUbMDeAioe4XpunlRoc6tioiofX58x7k7nzTBTFBSQA=;
	b=Nqo1eGTA+Vyt2p6JPxBc80mAjDLfidalMEyVV8yFMWk9uEFa/NM6SsYIlpz+0IKG5Xq/
	 V0B19UokeSIoEEzv7j7e4Y+sR9qs6rX/Ffh45g5bkfzTpIvjHggzNPLyVYrcGsXhCWukg
	 yCNvvFdKjov9+yphX5GBRyFU3wOr5aVEU0xl2to35L6M5PvWiPwE4T4UqZPHPpaignQot
	 khkQ4/l1dD7OMni5S+9iQC9MrVFgNoeMjKQ627bGas+6cb+g/opPM4Nx3FYfosQhE0FKF
	 fcWTbDPofB+MYUqicSCivAgEVSFXzYCzHJaVHnFNyzeH7NAy1kqlKycQ2TE4toT+kyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rm8nKBuD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E2C3606A32F
	for <ntfs@lists.linux.dev>; Fri, 18 Dec 2026 03:45:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rm8nKBuD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C67A91F000D9;
	Fri, 18 Dec 2026 03:45:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797565506;
	bh=BUbMDeAioe4XpunlRoc6tioiofX58x7k7nzTBTFBSQA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Rm8nKBuDA2c3n6iIvneyJVELaPSw9Nu8BEj3gGSuP0yLShq6AEIYLlqR04f4lIOn9
	 ZfuFAW2pjms36+CDbsy1OfcJmOn16FX0Rj0Sql9fYACwmoG7NfCFOgEXEvkAJC+sb9
	 5WgPESwfVfGMfyHkCvUG7V7j+uYsZhjqWR2/NGqOo8UNUsOJgyi7JV4/ICmSlSet1j
	 VkA7dfOmTsmyvEiaPyxGGZ/JDIPZKfTNGSRIe9ImVJkN4HP9E16PhObht57iE0adhG
	 fU3pZMBp8yrW+2XjM/csSt+cb1gp8t73xeN//aHskkLPY9k0LFqnda/ERYdN5pojau
	 PlN44U3QjSXEg==
Message-ID: <sashiko-outbox-276666@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 0/6] ntfs: synchronize the in-memory size handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongling Zeng" <zenghongling@kylinos.cn>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261218032125.2106955-1-zenghongling@kylinos.cn>
References: <20261218032125.2106955-1-zenghongling@kylinos.cn>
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
Date: Fri, 18 Dec 2026 03:45:06 +0000

Sashiko has finished reviewing this 6-patch series:

- Patches 3-5: no issues found.
- Patch 1 ("ntfs: roll back the size update when the attribute l..."): 5
  potential issues (1 High, 3 Medium, 1 Low)
- Patch 2 ("ntfs: read initialized_size under size_lock in the i..."): 1
  potential issue (1 Medium)
- Patch 6 ("ntfs: share the size trim between the write path rol..."): 3
  potential issues (1 Medium, 2 Low)

Detailed reviews have been sent as separate replies to patches 1, 2, and
6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218032125.2106=
955-1-zenghongling@kylinos.cn
