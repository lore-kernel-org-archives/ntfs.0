Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798407415;
	b=iG5srZ4QPJ7kAYKXla0BnDQFWOf9FDlYLZE94ESQOTDWbrWo6u/RkolAeeTqP5AZJw+r
	 lRqLx+WXZT124JOsYf29ofjeQv+kotuZld6OcC7mfk/xa/dGuGGQTcMLVXSphPgpCksnp
	 4p6anBUa/5zmwS+A3rq2SeQvMsvKBEPG8K2mqyaIuuS0qeKyDx5JFXuOgqGZllqSDdtu6
	 V/gdY0ulFdkyQoul9flK6RR1LZmYdq3HY+Uzqb20nRqyFT2wEwfb/aEbnc0P4oNTS6H1+
	 /FprGZ+JW585cGreuemdd+mN0y6uR5EII4jpg+nUurpnBK1iVrIgQwFtcckbS8hjTRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798407415;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-ZohoMailClient;
	bh=qrySx46tTS1HFR9kEIV1ne6KOdbgDU0CaMcBhxrapAk=;
	b=g1qrCxSxgzCc/Cri4MJju8pqTE4R/5pDbAgXcTgLur0E4moriOJqZ8YCfyiKkfRkFAnh
	 aXvW3voffbc7W5sJh1ts7QrEPkDhYf6ufyjGWS0xlplmcZkKCBZyFBs6siI5UN59xuoZE
	 /oy1zHF5BBONAkv99r5bpSFfrx7ZsRRj2B5UvuhvI3crkYGmQ/bRVxXgxJ0o0Mb5ZY2us
	 5Uk3iZACY6f9r15cuAveUBN2Zuq3EbbAOmeMQiJsbD1nZj3hZ6BtdPn2Td9PR3OGCn2B7
	 YWvWmZVAa8ZMX9kbSW0Xf3PZuOegv0vJzCCwoMyXaY02aJ9zWyD4dBWBzvPSIjCMYAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lucianonery.dev;
	spf=pass smtp.mailfrom=lucianonery.dev;
	dkim=pass header.d=lucianonery.dev header.i=@lucianonery.dev header.a=rsa-sha256 header.s=zmail header.b=YvRFztuL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.17
Received: from sender-op-o17.zoho.eu (sender-op-o17.zoho.eu [136.143.169.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5FE2606A32C
	for <ntfs@lists.linux.dev>; Sun, 27 Dec 2026 21:36:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5FE2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lucianonery.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lucianonery.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lucianonery.dev header.i=@lucianonery.dev header.a=rsa-sha256 header.s=zmail header.b=YvRFztuL
ARC-Seal: i=1; a=rsa-sha256; t=1798407404; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=f/OcMbw517qN+zaI/eK1rhOMsCSZZ3aqdRHz2aUNNbluON9Ywe2DHa9y96F8VDokpAZkiBXamn4RiaQk4EBR1tRV+I/FGSNEUauixpnSl7AFUjEZ7dssyuNd8dJIUcLRlOJlubBoq4j1AlKo3YFnG3Z3zmrGgBM9znNcj14ryaE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1798407404; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=qrySx46tTS1HFR9kEIV1ne6KOdbgDU0CaMcBhxrapAk=; 
	b=OBt/+eqZ4dA6rQECBTrtIH6w1+ZqJXDL5kus7xst5rF8QfTdoyGv13L3WnXKUgVtcYpL67KYAeiZUDaFy18k0FAZrKzNhwq9yYwq0NpBi/1yhMpMnu6r10baqKc7bdhPNdPoxf7pBcu+Wqc+UQUZahtx5iVW1oE7hLL3h1yyh7I=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=lucianonery.dev;
	spf=pass  smtp.mailfrom=luciano@lucianonery.dev;
	dmarc=pass header.from=<luciano@lucianonery.dev>
DKIM-Signature: a=rsa-sha256; b=YvRFztuLUhnp6f8QFns0eCipy4v2Jmyghv/zobILzHJnt0QV7z8nRS5nSgX44izGLVsm82Is3qLVcii/an4XH396R4KBwq6woztSEKBw/fgJ7VRLGkbcoTwdbLTmnIVNbcpdHR3e1yZX0t89uFMx3GmNU9mMqaaH0uWHj4haXdM=; c=relaxed/relaxed; s=zmail; d=lucianonery.dev; v=1; bh=qrySx46tTS1HFR9kEIV1ne6KOdbgDU0CaMcBhxrapAk=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 179840740235180.1850459918004;
	Sun, 27 Dec 2026 22:36:42 +0100 (CET)
From: Luciano Nery <luciano@lucianonery.dev>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	liubaolin@kylinos.cn,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] ntfs: do not report holes in the data of compressed files
Date: Sun, 27 Dec 2026 21:36:39 +0000
Message-ID: <20261227213641.1851627-1-luciano@lucianonery.dev>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External

In a compressed file, the sparse clusters that follow the compressed
clusters of a block are reported as holes, although the block is full of
data. cp skips holes, so a copy of a compressed file silently has zeros
in it.

Patch 1 fixes lseek(), which cp uses since coreutils 9.0.
Patch 2 fixes FIEMAP, which versions 8.10 to 8.32 use.

The bugs were found with the help of an AI coding assistant, which also
helped write the fixes. More exactly, I used an Opus 5.6 orchestrator with
Mythos 5.2 and Opus 5.6 subagents.

Luciano Nery (2):
  ntfs: do not report the data of compressed files as holes
  ntfs: refuse FIEMAP on compressed files

 fs/ntfs/file.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)


base-commit: 19ccdec18fd37b0d8444f1eccf231f2e344450a2
-- 
2.47.3

