Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798871519;
	b=wZRIX5j44XeQUwjTmZRhdlQrNronK/TgXxai3AIrbS0pQ4+ZzXMz62qLlTBjLAzkNrwe
	 h1sXUIwDjEXzoBHrfGzxDj0O4O8SGbLyL2LSC+gybe/8Ms5Yg9YUYn+rywBedTC5LbpDh
	 ko8MtGVtINV5Kp5dmTL8E7a6CSMwqH6gXviLpmTPmIFRfkUII7bX2S+bUSZkWoINRdGPz
	 /8a2547mu3OHOgS2PF2Re5zwZKZPIOW4kRU9pkQRHxMfwAycqNGptwBGO9JHs30baQhF/
	 6kkOfbek9uUBU54UgK7eAu/2EtvaiNar7vat6ZO/s8EcFPfVCdubHEIKSRJJgWp0wvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798871519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=uTnw4OlUp0YsiPvWAZo0sJygw2PWfLUWk0s/5m21K7o=;
	b=oRJ7gsGPvCcOhCP8VJOmTGr9WTx2HGIedrCqMiUnUMH9rao8+NKRFaZnAfbZjv+2Qw3i
	 fbIOr3HtBbzig/tWSppkHhcx2dh3NkWeoWOHn5stiP/1iel3kHshLbBp70kpxfxe8GB4v
	 rmPh3pRs4O5vP+dG8gT/Ff7sPpDyCDWynDP1SXJQG1+xIikXYHNA+UOUHRd7G8BHKlbRs
	 jHmqcSLNIHWNASpgsYdC34n6vCI4+1HM2pHkT2TzTfrCqs1yteiKYTnbCrITM1DCQfk12
	 ut5iM0ClrBVY1wXWdRdFILGJ3K+btOLk9mBYsAAOySQXv3plylZGYo2ZHLD3jYQpCvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aj3rVg4c;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23CFB606A31F
	for <ntfs@lists.linux.dev>; Sat,  2 Jan 2027 06:31:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23CFB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aj3rVg4c
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so78129295e9.1
        for <ntfs@lists.linux.dev>; Fri, 01 Jan 2027 22:31:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798871517; x=1799476317; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uTnw4OlUp0YsiPvWAZo0sJygw2PWfLUWk0s/5m21K7o=;
        b=aj3rVg4cHMGK7MkiIjuRNmJlVgiB4eLd9pAuEnhEjGgtP6tfQF8S4yOxzEHs+xAvcV
         ET8tglzN/W4qxM003klVsA/4DGzgtvjrthQyrJ8iHlNuI6Q3I9voOrqV8pDDJyVuGshM
         yeyRqfx0pgg7//DSp7lH3YN+zqX9tJSwZanWUvUY0YkK+l71azuKikVwRFW1LHHcoKaJ
         nlMVfV5zXounMpzAPI+ogouSHyTVVPmqGx87sUYznKoNXup0fqgNAdMwA1v4w/65+hyY
         PyAF0ygHdNnbOy8sS6f0eINAVwfniuP1gTMTSfPCrnl/wZDo2Cx2DrMLBcPJ1ftTSq/v
         rTVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798871517; x=1799476317;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uTnw4OlUp0YsiPvWAZo0sJygw2PWfLUWk0s/5m21K7o=;
        b=MrOWSocyT2GGekrUp8MEE5MgIrbxaTU64tJ5gCIQ1a6KbW1O8kQSdlSL9LCH87uIMN
         s771roD9/bGVgdX0IL2+lc5MnybX9ac2dkyyvdJdb97UE5b4lD83fgoFODKaTHPAsCCv
         bECn9IcQen71Z7hhQoN/XRHe0qVPgj/peexNKL/8dvt4I/j6suC6fZkGfkeo+07sYXmV
         2t8gDk04Xe/XZVVbTaJtJXLa6RwgVywvlXTV+pPENM8o5LlbrdjARbZXadS42mnAIJLJ
         ceCXw+jwzhCCGwUZeuvG2CCNtIVM+9GaAmJNZoFPs5nbZJhpMv6QUTeFNZXbzsWHOtVE
         h7Qg==
X-Forwarded-Encrypted: i=1; AL+hErEQFwB6tCQ4J/xRGhO5ls8Eqyn74VWnzvW6GAq8TLGToSz7Gy1wHFmszO2uWaEDhTkwsPm5@lists.linux.dev
X-Gm-Message-State: AB4q+uHWFDURwDP358hJZctlzd8tnIexyBuKiyGR9MEp7YShk/soi3E0
	YRCLeknLIJjQimMcRy2CIk071itKCH2W9f0+XBV7wGnd+/p9CzW3ZOER
X-Gm-Gg: AZFdTZceYXq8pfuyDysP2r+mVIjgqg+XcnV8GD2+8z6lxcfMdF5+OQtmN6wMrkz1+ub
	Q3IpX8oN2g3YKOEljZmf8O0/DsuQBSOKOFYoK6Ghu9MigYWUvNwiM4gSncvIchuUhSBHVhWxpav
	GoEb2RxILr8mVLTMCVpEyoCyHxGOKQIjvnGRH3y2qOdMrw8frEZ5F9F3PTpE/r1ezpALBjRVq95
	BTmz7gBz0gfm55wGSf2qgmYaik5llzv9gCTOEdFMgiA+vIqsFKELOxGx62np5mfsuKmTOEgKWh2
	75ZGofG2XTR7yiAPART8DpBVmDdCxXDasWP7SDMAUFYbMFrTVPU/4n7Rs7+oTCCFafVAr6/ID58
	0PhDifPVG5k0R0ENL3n7Mf8/Aa44s9rDM2JnKkwSj2+to41uLnsfz446qL+UFI60FVp5Au4usbu
	tTGj+yyRQg/XtMGkl+HxIHkZBxJVRqW1vi4OsgieDRS77FgxETBlpU7Kd3qrpwddslYgKEa+1jN
	cRM9+tY+FlSTEVCEQu0zLiDNLlWqgs2l7rLXDeH2TLGwdsTMvZvOVLAFMvW6/EbhlziBSGiexem
	uCoXLXBvTAhIUEvgEMColwpS8FgS0ksx2M2mkPrJ0dyoOc3uO20/CEcED9RZ6C+3VoR3nW1k2Xd
	o49u7cqF/
X-Received: by 2002:a05:600d:650f:10b0:4bd:46dd:e66e with SMTP id 5b1f17b1804b1-4bdcf85c5f1mr341957345e9.1.1798871517441;
        Fri, 01 Jan 2027 22:31:57 -0800 (PST)
Received: from cachyos-x8664 ([2a00:1d34:2e61:2201:2d11:237b:1eae:c38])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm739520945e9.4.2027.01.01.22.31.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 22:31:57 -0800 (PST)
From: =?UTF-8?q?Og=C3=BCn=20Mert?= <ogunm61@gmail.com>
To: linkinjeon@kernel.org
Cc: hyc.lee@gmail.com,
	liubaolin12138@163.com,
	ntfs@lists.linux.dev
Subject: [PATCH v2] ntfs: mark MFT record dirty after root index truncation
Date: Sat,  2 Jan 2027 09:31:01 +0300
Message-ID: <20270102063101.13941-1-ogunm61@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102060646.8626-1-ogunm61@gmail.com>
References: <20270102060646.8626-1-ogunm61@gmail.com>
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When ntfs_index_rm_node() replaces an entry in the resident
$INDEX_ROOT and the size does not change, the truncate path can
return without marking the MFT record dirty, so the replacement
may never reach disk. This leaves a stale entry in the root.

Mark the record dirty after a successful truncation.

Fixes: 0a8ac0c1fa0b ("ntfs: update directory operations")
Signed-off-by: Ogün Mert <ogunm61@gmail.com>
---
Changes since v1:
- Add the Fixes trailer suggested by the Sashiko review.

 fs/ntfs/index.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs/index.c b/fs/ntfs/index.c
index f80cd42ed..3c5b8f5bb 100644
--- a/fs/ntfs/index.c
+++ b/fs/ntfs/index.c
@@ -2112,10 +2112,13 @@ static int ntfs_index_rm_node(struct ntfs_index_context *icx)
 	ntfs_ie_delete(ih, entry);
 	ntfs_ie_insert(ih, ie, entry);
 
-	if (icx->is_in_root)
+	if (icx->is_in_root) {
 		ret = ntfs_ir_truncate(icx, new_size);
-	else
+		if (!ret)
+			mark_mft_record_dirty(icx->actx->ntfs_ino);
+	} else {
 		ret = ntfs_icx_ib_write(icx);
+	}
 	if (ret)
 		goto out2;
 
-- 
2.98.0

