Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797920952;
	b=3nvG0QV8Z5yB5aE7hrw3dXAcB9fD/OkUnkBTmPOpgKs1ez2EcUd7w2VZo0dutKQiSg25
	 LxXMh9O2jr+PDZbuioAsvpRJWGmB53duRmRgtkvNvhVVpzd5DEy+ZWRGD/7Nm7r1uiMIa
	 O6i1E5nuUDAelWX+4Ap/m0ZQ7oJfmMOaB1ZtuMNzd7X2murRRfthhKl5VvFSk1KgeXSNb
	 uqbJb+62poCUK9RsIaBkqlZqDbdFawcX1tnyrFmpGmHxDOhvHnACKJitjVtstY04scNM6
	 yct0AQMEH0rrB7HB46zKgxuYUol+7R/t19VJhUytMp5LpbB91CAODyzv/wZBeadB/bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797920952;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1l6IYXBlzbtGkDg08plpIhHs7R7GuDoW/Wa5KQluhJE=;
	b=fMlE8/tjq3vpexhV5JuV+13gR4nAt6j13Fu6uwn+paKon7R3k8l+LuupVE4atPzO+TUh
	 bFe2KR5yZ0DVk/guXyU2vzRBUyn/iYjyhV6bM0f5V7aHU+wj3WkcJMHA6F0CkE5/jCQ0B
	 lVWmBUrd67ZI9C5OsYzHqFNO0ENF5P4Kb0heyS4LJNjUfRfNNRXY/B9f3geYTNcjin/1O
	 tEDy49SmkgRKngyw7GCCY5c2so5+NTwWpBjCqFJcpdjhBUSy015p3aMjfEoew2WWrAdPy
	 shHQ0c50y1/fPXp0Rr3heNPaY4Cifq86kkP1I3dQC2zCkdVu0ZGE5MnB/n7KZdKdP5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y9DSWRBA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7075D606A333
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 06:29:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y9DSWRBA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8EA21F000D9;
	Tue, 22 Dec 2026 06:29:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797920952;
	bh=1l6IYXBlzbtGkDg08plpIhHs7R7GuDoW/Wa5KQluhJE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y9DSWRBAtky09xrGUwC8BmuHZj3qjMD4jJSIy9rjAVvE0FrXUuyb3Z29lrlb14u40
	 UE1FU5sVJ2hOhBW6OYaElpOomJhFTyWiMzttFnYzd0aTJ9pexLGBeT/R4K4KCHV1lK
	 KugGba+q0eFIJNkDhFmPfVhUSChpKbp1CGo8tdF/XfP33JsEV3VJa98dvISxRU7rDp
	 ScXUbsiPCK1jEU2UQqXu1yHYXpb78YiVC53WZZLyTjqbfggrwf+b152dC00/iS0NgD
	 QWIP4vVGj+rlIsG7Js9wnXkUf13iUY+64Nzti9V08jnrbTvaXM7QdZFh7vKFf1pb+d
	 YiTz8oEanHvZw==
Message-ID: <sashiko-outbox-283859@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 0/6] ntfs: synchronize the in-memory size handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongling Zeng" <zenghongling@kylinos.cn>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261222060504.1385651-1-zenghongling@kylinos.cn>
References: <20261222060504.1385651-1-zenghongling@kylinos.cn>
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
Date: Tue, 22 Dec 2026 06:29:11 +0000

Sashiko has finished reviewing this 6-patch series:

- Patches 3-5: no issues found.
- Patch 1 ("ntfs: roll back the size update when the attribute l..."): 6
  potential issues (5 Medium, 1 Low)
- Patch 2 ("ntfs: read initialized_size under size_lock in the i..."): 1
  potential issue (1 Medium)
- Patch 6 ("ntfs: share the size trim between the write path rol..."): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 1, 2, and
6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222060504.1385=
651-1-zenghongling@kylinos.cn
