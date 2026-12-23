Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798001023;
	b=TrMRyzYvZpeoItArUSduBkdKCFQb5tAnJIa9asgB/XcgFvfsNYCRi8LWjdAfHILoC3ok
	 M7fAyrexmns37txgq9j4PZWT+g7B2IHBHbTMm66OzsEW3t36AfZz/4PQfoTv1pLYhCbsu
	 5DZZtTK6mIoxA9ttU2IvpZGlkWzkNQVy4zoJHMBQtuuX1P9wJMkRgWXHXKFJSCW5ADs+u
	 MJUPVRyrW3G1qEew+xTPoZ/Iw5Y5cm5bbtkX5CRvOT+RANCKKR3rgX/xqsvM4xBQLhEnD
	 EiclA60LGV+mp1RHPGg2+KN+Cvqikc/FWNRzrcKRkRAJOTZb0i66+dodHbr7PtMdhAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798001023;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9hZUmUtSmU9ot+Gdq3NjVokx1oH0+TF8RM5sQ5RmLnk=;
	b=YVz5KNkkhzoMiVZdHj7ydPUzfJ/Z9AcrOKR/sONabz+pfLk0D5lS4RKj53W4cRrqsIYJ
	 Lr0zLmHCTIcoZC4GzjQ9QQkO4uQ0THke3AfuBVG8D2xMCL44uB7+D6qzCG8nrm2c1rf9P
	 oLXYJcMw9BKdv3tF07DNIdqeuTAExoS3NkszLnAGtAmc7EcV1FNK19pqAxuOogoVnEwcX
	 IU0Fr/sN0Rr4StPNXxwl4nRhuzwRNSWDX2NTC5KZSl6xhB58vBrsuz+zs4GEQY6PVGCde
	 QRq/0Mm+Jtjj00LqxAGGjD2jqXZvuO5KeHDMdKXraiZo+JJv6wLy6BD2FGJ6QuQuo5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U09jtV6L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93369606A31A
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 04:43:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U09jtV6L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01F321F000DA;
	Wed, 23 Dec 2026 04:43:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798001023;
	bh=9hZUmUtSmU9ot+Gdq3NjVokx1oH0+TF8RM5sQ5RmLnk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U09jtV6LQevnV9sCIGVsU0U5GRGMSsrvkdiED3pdUgbm65K721ES1kOfbA1rkHhGb
	 x+LQckAgpiQ7acstA6KQSIdHH0aXtrxuA+h+p8zn8qJe7a8P4Gfe923YXFIrOpBySq
	 GwUlHZyL5SdE6G+5kOi01KoeLIVrBRby3X9p6F5KxDsG1bL7Cnterk5nGWG2E0oxoO
	 Bzlb6kie7MYJaWov+YHiieHyA93Tux2NKyrwsVE2LGbGgvpHgAPHrWe/0rbSW4oZgl
	 yFeyEU83OGGz4ToJGHga7qDeqLXMLZhpl2ymLWVB2Iia0Jjvfu3AN7k3Xps1OnFz8y
	 P1uHMJOrYnIcg==
Message-ID: <sashiko-outbox-285522@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 0/6] ntfs: synchronize the in-memory size handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongling Zeng" <zenghongling@kylinos.cn>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261223040018.1875121-1-zenghongling@kylinos.cn>
References: <20261223040018.1875121-1-zenghongling@kylinos.cn>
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
Date: Wed, 23 Dec 2026 04:43:42 +0000

Sashiko has finished reviewing this 6-patch series:

- Patches 3-5: no issues found.
- Patch 1 ("ntfs: roll back the size update when the attribute l..."): 3
  potential issues (2 Medium, 1 Low)
- Patch 2 ("ntfs: read initialized_size under size_lock in the i..."): 1
  potential issue (1 Medium)
- Patch 6 ("ntfs: share the size trim between the write path rol..."): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 1, 2, and
6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223040018.1875=
121-1-zenghongling@kylinos.cn
