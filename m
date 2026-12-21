Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797842202;
	b=hdvZsC+IB74Ibn5eK0ZqcM46F1hUV6hW2NqxhO7YF7lzgR1JUdOlsaCSKSEg8DfN15Px
	 MfO3t/Urg2hR5PMzmLy5LMQxMjvb8T7FbzspnxSII79aM+EB9LBjUQKyQVuK++ubYh8mz
	 IzX7pvLXN+cuvWrgyTNR5JTO2AGJE3qN0lQE5sgOTuJz36qV7aB9eJ5UGC3jwJrGd7dFW
	 abr8E2PveHbiYFFtBFII4Y3//e5HnvpjYq8ub0nlLLet9XcyrHtePB5wsWJsA97R2i4Ud
	 cR8Rlfm58CTBG+TOiiYsHIIiGlmaq9DWJM2VshjciFi5ntEa3WQp58uCjrDf7cULshQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842202;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=W1+zBi3CcCFMHG4PBZ6WFi+Q76P0pUk28WBaylhUl44=;
	b=4rtLtbgj1uvJAFWPwHpe52f/e7dTUGTpqZyKcp/ONVQtm2DWLMDYVBOZxBSYwg4hoHxW
	 fPypbu4yPB7t5Yr1yx69FQ4sWwMqO8cGc6Ibi9XM7u2RmVx+0qW3QduVcdUWpTn4OfHRs
	 HTNibuxRMvMb5aV8vV+8raw+UNJ2QutqqIKAlJuewYwcmkosIFQj74hKvtw6rwOIs5iwv
	 oD+g0GK6XK1A2R6Ov/Gohek9fhbm1xtT/Sk1K8uvDZjqbXuIeumOKuoAONbyWZnROFGT5
	 B5ttLqlh1JoztRaCiBsIjTdfVvrWrQt9eYN6fKm2pVa0JDWmkvzh9fOWeabC8uB3bfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UBeQR3at;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B875606A31A
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 08:36:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UBeQR3at
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C37F11F008B4;
	Mon, 21 Dec 2026 08:36:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797842201;
	bh=W1+zBi3CcCFMHG4PBZ6WFi+Q76P0pUk28WBaylhUl44=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UBeQR3at3NtOzg9loiW8NwPxZsr9bduVs7iScD/pezqkSuBAVr+NHgDdyQ1jJfYi+
	 uYKagIttpjSn8hYRp7Li6yp4g8SYDFCR/oOwuaBIwUkEjtVqywoYXA6cK0KN00NBjS
	 d9956D97mgZ8Mr62vAn5/72qq+YJ4G2y7QnnuLsgF15aGNX8CdUsX3vNzMC/1+vwn/
	 nug9640Lgp20RQFpLSI7wtoa+ntF5VvuSlxoqm3tFLHMYrjF6wzh5IF3OGY/ZerkHO
	 fxCz6E3UEs85KerYVXFEVzOt0kE1xHve8CzZhDrrYVO+7dsEWLE4EFAVLevi5S/6Xc
	 Pr/WpZHCpVTDg==
Message-ID: <sashiko-outbox-281229@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/5] ntfs: keep allocations under mrec_lock out of
 filesystem reclaim
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261221-ntfs-metadata-folio-nofs-v4-0-39397c0bd435@proton.me>
References: <20261221-ntfs-metadata-folio-nofs-v4-0-39397c0bd435@proton.me>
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
Date: Mon, 21 Dec 2026 08:36:41 +0000

Sashiko has finished reviewing this 5-patch series:

- Patches 1-4: no issues found.
- Patch 5 ("ntfs: do not hold mrec_lock while readdir copies nam..."): 4
  potential issues (1 High, 2 Medium, 1 Low)

A detailed review has been sent as a separate reply to patch 5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-ntfs-metad=
ata-folio-nofs-v4-0-39397c0bd435@proton.me
