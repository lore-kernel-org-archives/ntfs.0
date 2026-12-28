Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798441019;
	b=Y4Km2PS9qZIHufO0t8FdnYzMAQ+oZDItOV6rni9oS1sz3+2tf/xsjNn2JKv3DYI0c2n2
	 wpTyoN5afbYoFMSqX3A9RFpIg1ijLZblHrIPL8F8OX0GA7VOzCkW71HdKHUuA4CjcsYNG
	 W34eJ7M5eHv5N6Wu8fPfyHK8jojfcCHc31Rn3kBrdQphC8eLSrplLbR/9dVRQ8vvwjD4w
	 R77C5sydp+99uicyAHyvRcfnTcxb+TwtSFCu7Ew6jZ/NixkxJJP67nh2MXm/4RHOKFAWb
	 eDvE0ozHKuHkn9XdsQTUwFNz70IVh41YAvRtz4c5ONCg7ZvXy6KBwMCB4fADWtbEnxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441019;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=w/F/AMh2eLz/4rjaRmhzS+fG9OJFp6FhO3QRzTYeFy0=;
	b=R8Nolhm0YQn3oSKx6yANjutTch7sAUOmiHMeT2In0RnTSjBDScbWlZbtLFwNcMk+oHuq
	 KOAv4C1kc4j9QzTiicwJNZWpQrXAliGkvBQNSHACVcwnW9POUQ4sS3BDn+zg3adaxyQoE
	 MvXl/B4iTbvRsvxmZBwV9SdI+z3w/ftEFtKWj7xzw3nDgffVYKHXKL8LSVp0t1iJbUFqU
	 O2eLBt7jIVn3omOabN6XQs6pTndMNdVOYKsP2v79nykaETiVc2K09auS68ADR6ndmzLln
	 z2yB21vBkG/cNxGa8TT3Uw7S70C2MCdAAQ8XFJJPl3nVtf//jltGCEI4bWPmjIl02dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BW52ohho;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9613C606A682
	for <ntfs@lists.linux.dev>; Mon, 28 Dec 2026 06:56:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BW52ohho
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27A331F000DD;
	Mon, 28 Dec 2026 06:56:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798441019;
	bh=w/F/AMh2eLz/4rjaRmhzS+fG9OJFp6FhO3QRzTYeFy0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BW52ohhoQbZhFIY5EiVHGc6gEiNa8RmKIgBESMIyRcM7TGBRyHPDjabYE+LsKE3c0
	 nHCieHSjsRsfy0+sd5KBSfElcqNWHcgcc3rc8H7MDbBUmqDuZvUHadzaXB51Ej2ouh
	 hRaZ+I4pKrcSblnsKuxhbQI0hskiqL9EwtKrV26oljULsizAG3t4P+XjRYEX8jbhV6
	 jC+8AuDnVM28ypn6nyb2qg94HWT0MebDLX6XISxt8ueOekUlauORP/9R0mwD+pt3Xc
	 2JUCD4D7aE8YTP8WoV2U3EhM1bp9vKoSoq2bk74VyJ88rrwOv1YQDDZ5YEpF8XDFwa
	 kFGhlvevoAqEw==
Message-ID: <sashiko-outbox-290083@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] ntfs: refresh stale mappings after a runlist
 change
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongling Zeng" <zenghongling@kylinos.cn>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261228063728.482560-1-zenghongling@kylinos.cn>
References: <20261228063728.482560-1-zenghongling@kylinos.cn>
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
Date: Mon, 28 Dec 2026 06:56:58 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("ntfs: install runlist arrays through a helper"): 1 potential
  issue (1 Medium)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228063728.4825=
60-1-zenghongling@kylinos.cn
