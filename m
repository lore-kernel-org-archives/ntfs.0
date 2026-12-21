Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843265;
	b=PE109BOEtSLXUGsDSwvFJhYcZONq2KY39Anx5GO1TmhhEdB3wI6RydEfaL5zZlixAbqq
	 ej6eD1rS5qVrSIiq2HULFLLmihmOAEY4Xp0fOoIBl/6qV5XHnStQzWV+FWwg7uBDfDjfc
	 enZEadBdEj5YT3SYelqsoj6WdCDLGCeJv35eWEvukvdYoxlTKtcSansEQiOy+iYg4Vo3v
	 ycyxptMhWMR3M2yuDZN/aFi9PwoChXziBSj3SwfRw0IFchZmAJzXam5LKgBkv+TB12tzh
	 SdgQiyD6JGPuYJ8Dov01QpgF0gp2Uak0CeBD+qdWIppA5cMaLo/qYrEb76606sbyVEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843265;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TSO1ZKGJCXWzjuZNZvDAdJ4VcDiH4RvYVVtiq1Umj/A=;
	b=ZTM3qURqNAV5gecTN4zf++3l+jSge0cGsKI5EX5tyvrxikTikEVNxOar7h4oZR47/NWt
	 0A0+kJ8eP96HOSYxHHzg/EffuHJeLikK0GfzrLBIQgJNeNYRP/pJUPFqM/2p0yyjY8/Mr
	 dJSoF/og8A2HAPDq0bFgoscToWrG6kHqnRc5zsqF6gI/bSKLLm1fOohiPjv90kFG7/UM7
	 x9AnFBP9MFsg4te5hsujmzDQk06YqQy9nGiSRgJaiIjFfv+UCxW76Yk9fY6fPVE1V8JMC
	 dg6WNsCriQeQra3FixuV/txJ/+72EtZLcvdh72dNBBFZUIBaUov+dM8HihZ8wWpHiKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FMOrxBpL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ADF9606A31A
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 08:54:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FMOrxBpL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0274E1F000D9;
	Mon, 21 Dec 2026 08:54:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797843265;
	bh=TSO1ZKGJCXWzjuZNZvDAdJ4VcDiH4RvYVVtiq1Umj/A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FMOrxBpLZtU/T83ZFtt1/tiR5RFjU0FnT3F6zgk7dvTlAS7OAYAgQPJeLoxYkFRP/
	 fUqeUpI+tdEpbR5FxEzvSqoArSgdoCxQ/8lYZ5OdFqT9LT3QUbPrQ0XlMN8qq10SWp
	 wqAQtvbspJVBQxu93MMhoaKWFJ37NuayN0DkAizu2Zkff+JnPIpGBBrhFiTQ9cuGex
	 kknz6k3pdpGcF/HN6IrOSM8DLfTdt7RNz1H6EY81rSSu0ukicrT9+Del5IHvkdC7Rb
	 54r5xKPetJot9o9Xg8wvuxlpVekZcptv1bmHVLP0tq7nufHaAzYioZs+J1jbGX/iPR
	 ciDLIDC3WKcKA==
Message-ID: <sashiko-outbox-281281@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 0/6] ntfs: synchronize the in-memory size handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongling Zeng" <zenghongling@kylinos.cn>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261221083243.603671-1-zenghongling@kylinos.cn>
References: <20261221083243.603671-1-zenghongling@kylinos.cn>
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
Date: Mon, 21 Dec 2026 08:54:24 +0000

Sashiko has finished reviewing this 6-patch series:

- Patches 3-5: no issues found.
- Patch 1 ("ntfs: roll back the size update when the attribute l..."): 3
  potential issues (3 Medium)
- Patch 2 ("ntfs: read initialized_size under size_lock in the i..."): 1
  potential issue (1 Medium)
- Patch 6 ("ntfs: share the size trim between the write path rol..."): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 1, 2, and
6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221083243.6036=
71-1-zenghongling@kylinos.cn
