Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796694582;
	b=J+7viblEURcmsSuGoDkPDfpm9UdS949T1ki6SN+Bj+ArExVP39PzjXxBlEhxIN4eyFnk
	 XBjCpvOWx2Kl9v/2ZBF9vvwjb6b7sXI+kcZt7erOLYXpjgg19d0UEkaa3/gWPITG47QKi
	 gOFb4FwNzjBFaKJzdXKZUwuwWk9FNFagQ0q545EUbU9L2SkrFefyKE1fpVolx6FPlNYwL
	 anJpH3CBiNsybN+zpiN+HGVs/oUhJjoXrKI2rPZ2/isdIqWKyh+Oj13hTYfTvBs8lP8Up
	 kWQ70t6Q+b7tYl2dsjOZq4dYSe0LRxMqSndjtHtwsIIptQEwyAEgNXlzmjXXwsVr7hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694582;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5gznKs60tyaIgXnYhpOmzsQwrMIyXufNgnQjHzSb7uw=;
	b=0vTKi6S3reUYs9yh7sg7LQepWLnvgqhM0rLLB11a+oGkeA0Sdwn4iXHiwp+zEp1dfBlO
	 f3hdxSdrmGi/3WjWIMY7GgVqrwpoBxAFmor9EcJKt/jCSoyGp6id305KTqL9TGATywUEx
	 4QYV+rFeU2MyfmSc+dmoih2D3iF1fSM7/XzteZjs4FJFkAkF185Ozo+CXA5OKMd62/VAU
	 3PF174h/LTpe+a3fOs73URUt9z8Yp7+g0CfrR5gB3zY/zVMObZ76ZXGjM67dzAKmLqUnG
	 TjCnGllSuZ02gZJf3/BSWmmFXT79Co5I0vtFC+5nxT2PTqjs/2/Z3DvJEiV5XgINiIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OM+JrMli;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF7C3606A32D
	for <ntfs@lists.linux.dev>; Tue,  8 Dec 2026 01:49:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OM+JrMli
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A1521F00936;
	Tue,  8 Dec 2026 01:49:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796694582;
	bh=5gznKs60tyaIgXnYhpOmzsQwrMIyXufNgnQjHzSb7uw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OM+JrMli6hJXjxB97Q5ajP76dNKocr6WUpYFalG8Zv5FJgcXUcjkRVIcxNEUjEott
	 IGXkOD1v8puW5ENDThGWqLZHx85NLj1BOZ3F1qK2yfe5Nz2MtR+7ChWG2KYLtO/+Qa
	 c4OM1VRzWodry6zHNIZ+wCGvMz30zayWhI9jvCkGZofHrGX0xpXKSwdur9LTwTsQO4
	 CceN2XQi5pRmkAJ1WUDJBQopTsvWj7EKK8JHFxX3sM9O3XQQBAd74HZYhT+RrdEpfv
	 Oy+09W5+8CaRXlPF7EjsgZIvUu4GzU1jxAiGloheLeWXU7ykH1MhGXoxhjvG5CbGhA
	 5BV867UsGIxkA==
Message-ID: <sashiko-outbox-255564@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] ntfs: fix truncation of the attribute compression
 mask
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namjae Jeon" <linkinjeon@kernel.org>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261206225007.21604-1-linkinjeon@kernel.org>
References: <20261206225007.21604-1-linkinjeon@kernel.org>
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
Date: Tue, 08 Dec 2026 01:49:42 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206225007.2160=
4-1-linkinjeon@kernel.org
