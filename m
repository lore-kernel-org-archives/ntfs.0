Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181351;
	b=RhIV7wxqI7D1iSjbpa3cSY2PotqIzvSJZjinb3D9a22dOZFZciU+pq5HvXYWu0MVIqa5
	 W2ppY099EKVlO1u8MwNgCNKRfD3qdj3FZV9SyWosqoFE2Pufv7txS8itTlDhRe+reUn8C
	 3ezt/J11C6q1yiXgGXNrnCUM+Q00mdMoaNzbaKRuIMtVYAfnBjLftpeJcDm8JikuGO1Fg
	 qEAGXYBmQzNwGxsXOvFtSHyx2gikU6TOnZLVklVrL58/3Enije6BqeCwxMDobJyjDTLDk
	 hK3T7nATCB1iDPUpXbBTkNRlT3sIz0Rxr4hc3Ah4b8TThU7xw4eJL+FHUL1yIypk8nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=At7tvDXmVNHT4nQtwfNy7uub+yeJ6UWkCburROXmDtc=;
	b=JDxVgWY15cUFXnqsLywYNFmPFYKQ1zNPVdP4rfZXy3Ms+u7U7/v9HVSRSwJUKd2tfJyC
	 N30BHvAm+5zcAF2msuV1i5TsdIhtzuxkIfQm1hM3JWxoR618DuHhivrCGHxv2zf4SrGqs
	 7bPaXoUNMcRGSCAyy0SNmLJwz3++4m9YNCjDS1ejIGbxbFFDc4h34YxNbuQC0Wqwv+ecp
	 vu6J/0j0r0nWifc1Q9ecI9vujj+N2z3RFBIkHr9v0rZG6nOW7EUAfkqBhJrID0HnQZZkS
	 Y9jsy5RXMRV6MT7b3EYGp95llZN9otJr+FVW84p21FB58Kynq+Xnq5UFNq+bZQaFt8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OU8xEnuu;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0242F606A331
	for <ntfs@lists.linux.dev>; Wed,  2 Dec 2026 03:15:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0242F606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OU8xEnuu
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so6798801f8f.0
        for <ntfs@lists.linux.dev>; Tue, 01 Dec 2026 19:15:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181349; x=1796786149; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=At7tvDXmVNHT4nQtwfNy7uub+yeJ6UWkCburROXmDtc=;
        b=OU8xEnuuY1u+5sCFU9iENb/bfleq1i1cT35RUJNbReJtECX5vGs1luQwX3e8WcFapK
         0noUrqEyblu5eSO3OupnOytpySC1Gc/nISl8RPgIRL3Sw4MiYxGd+9aZ3lieff3n7EBD
         R78a/IjHBNcYi4BxDRQvAaA2gFzIEUx6VUMMEmVfmUt+hSu4KBoK4314v0m5KOBpBNlN
         1eaxOUVAHvJKCji9XncPRTSqDOo4LUFs9J7T0K7+nR+1fPQ5D8dspvScHc56xE/7nmAO
         lHwoLnQldnnDH1fumQNmtmvg0M37Hy1Lf8YrJ5qVsG+xbXacIN0doJqG6mqSqOKHRcaM
         qRsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181349; x=1796786149;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=At7tvDXmVNHT4nQtwfNy7uub+yeJ6UWkCburROXmDtc=;
        b=2UOGLTA9M207kFlu1g7kmNfQedGZrEOVcfAsolSKKxxOPhEDHCYMkT57w6AfiWb9gi
         7TmELrbdz0Lu8iwrmJcBr3zwnX1rNquFCs0le+iBzKh8sc2ITZm7MJ/KZdBWLHOKyTlV
         p4slHuJ5cxNr94GtMeq4oJdZDMNBgZA/c3ZGpfPTxUqBN8zpCR28EvdZLytuU7uqdhkj
         dtnoV71mPBkC5lDGMp1KWfm0eOqwmDykAma5/ahUyTpkgILWx/NQTLG1Vo0QlOHjxoIB
         60iQRED1Vd8tmZAav9FMNcI/eZGV7/hBAUQEIlXxis0HqHL/ZFK0Klhu3dtO4aS6QAan
         4yUg==
X-Forwarded-Encrypted: i=1; AL+hErEdeoowOwcs1iFsYsZsidBAE32cGl6kQJtdoky/73sRhqjvX8O7tbZTZ+oDYnLP9ImN9XcQ@lists.linux.dev
X-Gm-Message-State: APuU4Z8tonXyvHfy3rhwLHyVf7Is9fvJ8+9JhooE2NOh/sonuMBNhm2O
	60ALWNx47d0C/5icIpp4DW3ck85yohmbMoydmE/Wxip8iau+8R1+IIiYuDb5IfKGcMs6glds
X-Gm-Gg: AZFdTZfYo16Nr2bmi8plZjjyB912T+1fK7Z3pkScyVjBYOKH6xgydtVnyRjq9RmFxkb
	fR94F5GAse5kNP3QJJmr3T1TW17Rws0+yNAVly8EyA1UTEQCsfUoIr5LFf6rw4UnUfAgm/S7hs5
	dHfxSd+lHyBKRhMy6e5ZjhjF84lDPJymCt8XA3jMgY9zJTm9V1j2/ET5rdradTSap7gPwp848Z5
	VePlVQREeQ0oeqXqa/koGRDKRzVDuTLNAIAo672lPyPlJaOQa+Oft+BOJYPZk5Y/JMek4CjTI4F
	WBun0MgvsYkwEUH+RVvXHEacyUdgnn8v51V/V8WKdbiA1YG1qzdX8TB+In8pIlgjEC0lzT2Y+9q
	jjkO38BdhbxcE2E3Th/3izpqlPF8g0Pqw491DFE3xxOuKguxKd+6Q0aNh8a0u6GKfiM4doyDf9X
	i7J7wgQE/F9YwChs49eX85Jnry6Bx/jdGFi7vb2zz1XgUICz0IVYosHxEXsBOQjaYMSYvYKeKmH
	Oofqx0OoT2rw7YmwMvd2M+WfsSsjUP8WHwCJkCwGQZ5GeYQKP9BeY8fsUltHnhts0/OvWw6kfLt
	9mRVbPGK0SisItu5yF1PjkfyGTEZftucPp/Cqw==
X-Received: by 2002:a05:6000:4812:b0:4a4:f86e:d90 with SMTP id ffacd0b85a97d-4abb5db5c7fmr69821715f8f.52.1796181349335;
        Tue, 01 Dec 2026 19:15:49 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm73334766f8f.4.2026.12.01.19.15.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:15:48 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	ntfs@lists.linux.dev
Subject: [RFC PATCH v2 05/22] ntfs: Use PAGE_SIZE_MIN in NTFS_WOF_MAX_PAGES
Date: Wed,  2 Dec 2026 03:15:08 +0000
Message-ID: <20261202031533.1665444-6-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031533.1665444-1-ericcurtin17@gmail.com>
References: <20261202031533.1665444-1-ericcurtin17@gmail.com>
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

From: Eric Curtin <eric.curtin@docker.com>

With arm64 boot-time page size selection PAGE_SIZE is not a compile-time
constant, but NTFS_WOF_MAX_PAGES sizes the folios[] and pages[] arrays.

Compute NTFS_WOF_MAX_PAGES with PAGE_SIZE_MIN, since the smallest page
size needs the most pages to hold a compression unit.

No functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 fs/ntfs/wof.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/ntfs/wof.c b/fs/ntfs/wof.c
index 294dbe5d711f..708a0b71895d 100644
--- a/fs/ntfs/wof.c
+++ b/fs/ntfs/wof.c
@@ -33,7 +33,7 @@ static const __le16 WOF_NAME[] = {
 
 #define NTFS_WOF_MAX_COMP_UNIT (1U << 15)
 #define NTFS_WOF_MAX_PAGES \
-	DIV_ROUND_UP(NTFS_WOF_MAX_COMP_UNIT + PAGE_SIZE - 1, PAGE_SIZE)
+	DIV_ROUND_UP(NTFS_WOF_MAX_COMP_UNIT + PAGE_SIZE_MIN - 1, PAGE_SIZE_MIN)
 
 struct ntfs_wof_workspace {
 	struct mutex *lock;
