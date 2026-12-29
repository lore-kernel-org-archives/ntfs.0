Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528169;
	b=n8veOHuo3Ki69JOxWv/C/ITsjxCvyDz3iLXfvAfSpvxz5CGKAMdhSddizXeyE5utzW+/
	 v/DPuIZK6N67wvMBkxCdCdUdKPqIy1ZLnP7Lv0K7eaG3emgEsbkLF9FqJJzrV45x9J2qz
	 f7VIBZxOogoISRz57ldBcpMoZsuApfas7+9UULTcuUU94RclScJyWypH8w+JR8EIk8OX0
	 xYsPZoWkkeT4fKPS7DNGtX23DGZCmJ0956hdrm0JGihnyzu8NREELKhnFriFPdBiv3wag
	 G+UAy3yFFO6dXrDCrbgsU8pSA7r11qGOJFIDf7CKYicPb5MnJzxRRpGzj8WAhKiyu4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528169;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CNtkGz8uexFmHFhBML5FI2elqmWUPTZvuycLI3U27qE=;
	b=ZJEsGSqU5mnf822walbGIaivOBCX6iXQTHG5gx/nqwZdIPfEIo+Fn/QThj96sg0mNO58
	 DlHUQl91DWvUGLN2blpeut+6pEyCN0ZvCwm7mX3RHEqn1B7QV4wZv9yy66/jVYWQjOD7X
	 D0RmuSqkpalxFW1Pxaa8/gHkdXclQ4ONO6fkPn42aPV9QlTEYUDJWOvidSIspDnJQejt+
	 xUxWVwWJSQWxN3G0ADkhSeIUBFe7F89+rSVHijkJUEjz+lRSXo4uSfr/aMjcTXtNygOib
	 iDVsgdIMadJw4y4+wMyLS5zxFMQZbs9mDm7ISvoN7fHcyPOiatjtl/y9KHzfWMQEsYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QYeP5ifS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4EAF606A31F
	for <ntfs@lists.linux.dev>; Tue, 29 Dec 2026 07:09:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QYeP5ifS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43AFF1F000DA;
	Tue, 29 Dec 2026 07:09:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798528169;
	bh=CNtkGz8uexFmHFhBML5FI2elqmWUPTZvuycLI3U27qE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QYeP5ifSabCcF7zkGfzTD+JsPOgnIyZiOh0WvqFZIYvjmEF8BXC+TJ+jaTIVKeWtq
	 IA4puOUhwUMC8dCO76y1Ve21IyuIYxspKs3LD4isVK8sHgDOfcjb/BBrZFfaHRseCK
	 2flaCZs0TkkmnpqGyOb2KV21tgc9Xkkm2ONtKKutH7gKypP5r30q5VfxkqxqKfyd5f
	 8+mo/wX58IGYe6vQ9ujLW53A80cRgrY/UGvXRIIk6G6fv0xHp+yYAcb93x/A9UzfPx
	 +bfIhkggGHCOgYUS+MZA4VDZa9ZwtX+itLykCg7SPuE9gZxV8clovNsdcfRPgsX3wD
	 F3sbZPjf4oi0g==
Message-ID: <sashiko-outbox-291234@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/3] ntfs: refresh stale mappings after a runlist
 change
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongling Zeng" <zenghongling@kylinos.cn>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261229064620.1342428-1-zenghongling@kylinos.cn>
References: <20261229064620.1342428-1-zenghongling@kylinos.cn>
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
Date: Tue, 29 Dec 2026 07:09:28 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 2: no issues found.
- Patch 1 ("ntfs: take the runlist lock in the make_non_resident..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 3 ("ntfs: don't reuse a cached writeback mapping after a..."): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 1 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229064620.1342=
428-1-zenghongling@kylinos.cn
