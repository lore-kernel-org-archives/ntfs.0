Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709897;
	b=pjrh8m1nU+gjNpTfzc7KBccxejqu+9RrC4fP25D6GJKQj06D7W7nk8JdPO8K0uo0K6DS
	 L4A022JJ4rxNFOO7RYVvzf1Oy8kf9HgXyqAj740hdB0PO2S/L4LpLyfD9PDi9nDsotL0R
	 O9V+EG2EWmgHg1Kai/Lr0nmfAUNhziEoFrAAS2H1CmtFIaAqSEflQULNe77N6fRTauJP7
	 en4rfQZEgL5kJSO3huWBJvCwFCx0AEN/je+dcJ2+fnIDqJs6dM8VGl7j5eAsjTd+qnKKz
	 mFIg1vF/j0u54jqEn3WbeTCqblYD4zAm+T0XWPf1fxvzb2qlZz/mhqhIHaqXoH5VtQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709897;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nv82om1A3SUgazMEze84Iv2E8Kl5CEmq937mn6KPgog=;
	b=NwbsCS06B6X2dhhUctlFtZz80F+NEeLIj9duDICjMytliwWdYXv4tMK8zLgVn5+2i1ZJ
	 puOKsLgWIQl38X0ye/M20iltYz2+PHziLlZog4PZGsVjqzBjlicpUFsmgyDzQjomzvsYw
	 E8c3sF+sczSHE0ppZvpCmNbmWxXyIMfAOf3EDf/qlyQCIPjysSvqLivCMZhVirLZ45Cdj
	 zrk+B33danbYWg7wUFFUpsU/6BKqJxPIL2UIKE1EF6o8UPx9NN+IXk6QK0SkHe4+qePrE
	 IywR3TpIEiWk7lXcrkNhvkA1eCADOE14qNZRuI4dDkEiCllq6o1Bk7dSA6sIVnLefHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bp5yCuyP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A32F7606A31F
	for <ntfs@lists.linux.dev>; Thu, 31 Dec 2026 09:38:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bp5yCuyP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 196E21F000DC;
	Thu, 31 Dec 2026 09:38:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798709897;
	bh=nv82om1A3SUgazMEze84Iv2E8Kl5CEmq937mn6KPgog=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Bp5yCuyPJSS/3WmgcO+Hj/ECLDN/oZLKJKONwWhKlxDa1kyrPZuhFdRryaXeE8R4o
	 VnPYzCh6ab5lDNsBBFhvepb+uXL/2Ji/eRq5D/PK+DbOda1fPgNb0uUVfGYF57lvr1
	 XvkxhHobkFmgLxJEZidYTmB9Xp/UfPAqfu3+kaBg0Fyl3tLCCOAYAfnAJa9vnThVzV
	 KDELW+R7TUptYeFJyS816Q5dNk2vzXPNgjoqIWxJaUlCkN4yW0ht6XDGAIqYYJNqKR
	 /KWdxyOXBnIudwEy/5eFwmlRWIqcbqfdwJgFxwvhCmDfFRUcB5DGwcVs7mR0nkUI0W
	 pjdnHAMZOKOaw==
Message-ID: <sashiko-outbox-293785@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ntfs: fix error code in ntfs_attr_open()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dan Carpenter" <dan@pereq.eu>
Cc: ntfs@lists.linux.dev
In-Reply-To: <azYhl65elnmzDliS@stanley.mountain>
References: <azYhl65elnmzDliS@stanley.mountain>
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
Date: Thu, 31 Dec 2026 09:38:16 +0000

> The "err" variable is zero here because the ntfs_attr_lookup()
> succeeded.  Set it to -ENOMEM when ntfs_ucsndup() fails.
>=20
> Fixes: 495e90fa3348 ("ntfs: update attrib operations")
> Signed-off-by: Dan Carpenter <dan@pereq.eu>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/azYhl65elnmzDliS@st=
anley.mountain?part=3D1
