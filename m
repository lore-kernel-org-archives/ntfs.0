Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798805704;
	b=yc70UjiTP+qg0B4sr4sZix47g3RzR8NeBuRKOkE8FIpK/97e7skajYoh9WAR4O8Rtxp4
	 9VqX57uWf7moUiGULvYQSWILdBeF3I9bAAdJZ3ozIuZ4ZCKYzJGP7OBIgR0Dy7RyRJKe8
	 KpCekqq+x3qI4OGB2sHrjuiA/oK1eebAKol279k0Trd+pny8KerYut4Og9vhjh6vqARtA
	 a92vo8o2ZuLdDmiCnikAA214uFgxRbSLxeTa4u/noIeTr+EIMQ9YIAZbXNHkeiORYKxrd
	 +QCjHy0VGFVBtv2GUYpMGsPXKLD/3h7aGq+GXICBKE8VnanclSWfi5DvaBjiBk+5GyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798805704;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7j6QciQBt+NaZiA2nwcEmC+YsOnXFKmu83wgc2j495E=;
	b=M0KpfFKLWfV8yR1x0rLhGR4i9EGQ/p8+6FMLfUC5119QUdNnP3tkBQoZ5AdbfEYBernE
	 ZQl/tuUXupwJhc3q0gEr0S3rEysRyHW7cSpAG4zaziLWRF99h9b/EgdMlqut9DVUilD6C
	 Tqo5L0PXxVjdqBukx8PMbgtoLIk7MdLpsBHZbsK80t+FkAX2G2klZiVN5v97pAsWTcaKO
	 tgw1LZ1FyQEWeiK6VK1c6X/bAh+ZutY8IHlBq383+Qa6ljK4e3oAtZdzVPn8yln75WbBe
	 8uB1A/jBN6WBW3yHMPlObsUhLcuT2LT82KzaVHfL0NZZv5Z201+MKfEG9Y0efCiyNbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hb6gN+Iv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84401606A31F
	for <ntfs@lists.linux.dev>; Fri,  1 Jan 2027 12:15:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hb6gN+Iv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C6241F000CA;
	Fri,  1 Jan 2027 12:15:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798805704;
	bh=7j6QciQBt+NaZiA2nwcEmC+YsOnXFKmu83wgc2j495E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Hb6gN+IviBQmkurg0EPKyn743KBdWgT6eSxc0S0vMAKYBkBsgach/b7+gW60cxdUb
	 UIt27Xtcb0Jg8UjwdyOYQytiPJ7qKMyaseTL8TcFNeEwJhurz9IYaBxms+kITa43MR
	 Fb1pcuU2Kau1IiQuPruUGaSNmri6tpVkamoCB0no5PJ9H5eVBQT4tJXyuqNRLb3e39
	 7+TmtkfIGtE1GI6BiZNYXl/4pd1gZ9GWpVXhuOYBIbR2iQ1j3lRJYgz0O1iBYrcvlO
	 oEdLFpjaQFk8vz33cKtNDJ885ljfI8TeePIN7xs5DkO4BkhYE9AVIF+RiGg/0/NDo6
	 AaQVjjsBt6hqg==
Message-ID: <sashiko-outbox-294701@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 00/10] ntfs: add large folio support for ordinary
 files
Reply-To: sashiko-reviews@lists.linux.dev
To: baolin.liu@linux.dev
Cc: ntfs@lists.linux.dev
In-Reply-To: <20270101103427.3388463-1-baolin.liu@linux.dev>
References: <20270101103427.3388463-1-baolin.liu@linux.dev>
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
Date: Fri, 01 Jan 2027 12:15:03 +0000

Sashiko has finished reviewing this 10-patch series:

- Patches 1-4 and 6-8: no issues found.
- Patch 5 ("ntfs: keep space for MFT growth during delayed alloc..."): 7
  potential issues (2 High, 5 Medium)
- Patch 9 ("ntfs: invalidate the page cache before fallocate cha..."): 1
  potential issue (1 Medium)
- Patch 10 ("ntfs: enable large folios for ordinary files"): 1 potential
  issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 5, 9, and
10.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101103427.3388=
463-1-baolin.liu@linux.dev
