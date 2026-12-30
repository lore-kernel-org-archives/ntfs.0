Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798614888;
	b=M2L4UMgHev4z0WrhElmAj7iAy3RSkH05nBuuY2QLu+VPzOAHNy6LHZ/3Q15SFz02D7Eg
	 4XtG7PnAJej+td8jQfv6USDuAU+PHmdy0S+pw7lAsDrY9wiSIm7wwzYRgI5H+yL4cw/RQ
	 LSOhSZpDVMnoMFD9L8E6EfPfncq6WZPbh9k3Hgx67qC3MIoH7wzWt9hbajOgiaw6LOQNP
	 0JwHq7ekLrKTGks284B1WeHYYvFigyAcAfsM/0U48gqo6SCIlQUSlcypDatLA2vqqfNFH
	 MoTSd3x7veUpK9k/tQ+eY9fba1CojowzkUziCNMzGGv07kJcj4kWiok6263vW0sGi4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798614888;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=g2UBxhisrYDMnT1oJA+dmmTP4s7nivZtUrbgkIQIRts=;
	b=fmXXPiOv2Vv4sOPfVuTsXxiEMK6o85UQBu2aa5eGInyNIHn61ao75aAWKPD4n6zSOAq4
	 92XJFzgi59+6Ir4bAlAVfqq498o9oVYyRe7d/FX3HYsZaZ5OxaeSst9YikXdYYW22f/PE
	 tNJcrGHvYqLOICukF7n0TPEPxc/jF28GEgKonrk4kd4h191bPXiDg0+hSBkxzHsx9fCxw
	 07eB2fGArXXJRc62SFKTKK/ipo2Mo9pRcWtsKc2TeTrrYnKIaqP+gAVusp0hEn0v401uA
	 XRbn6RuE0+VGsRGZC2DtNxMMzAvmRIxTg4CwtyNEKqT29Ee67/x+7/Stc2RF0B+XPuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EC00606A335
	for <ntfs@lists.linux.dev>; Wed, 30 Dec 2026 07:14:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EC00606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: ab742f70042011f29a56ed5b684f684d-20261230
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:80e9423e-4313-47a6-a2df-b80d209e2cd7,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:8b860ef9b0c6996749f905d9f33c4511,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|136|850|865|898,TC:nil,Content:0|15|50|9
	9,EDM:-3|-100,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,O
	SI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: ab742f70042011f29a56ed5b684f684d-20261230
X-User: zenghongling@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <zenghongling@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1654367463; Wed, 30 Dec 2026 15:14:36 +0800
From: Hongling Zeng <zenghongling@kylinos.cn>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	liubaolin@kylinos.cn,
	zhongling0719@126.com,
	Hongling Zeng <zenghongling@kylinos.cn>
Subject: [PATCH v4 1/3] ntfs: drop the dead runlist store in the make_non_resident error path
Date: Wed, 30 Dec 2026 15:14:28 +0800
Message-Id: <20261230071430.3255566-2-zenghongling@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261230071430.3255566-1-zenghongling@kylinos.cn>
References: <20261230071430.3255566-1-zenghongling@kylinos.cn>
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

Every path that reaches the err_out label of
__ntfs_attr_make_non_resident() arrives with the attribute still
resident: the function returns -EINVAL up front for a non-resident one,
and the only store of a runlist array happens once the mapping pairs
have been built, after the last error check.  The ni->runlist.rl = NULL
on that path is dead code.

Wrapping that store in the runlist lock, as an earlier posting of this
change did, takes a lock on every failed conversion while nothing looks
at the runlist, and bumps the change counter of the later patch on a
path where nothing changed.  Drop the store instead.

Suggested-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Hongling Zeng <zenghongling@kylinos.cn>
---
 fs/ntfs/attrib.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index c9e5e06a3fc7..af3a24101345 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -2370,7 +2370,6 @@ static int __ntfs_attr_make_non_resident(struct ntfs_inode *ni, const u32 data_s
 		ntfs_attr_put_search_ctx(ctx);
 	if (m)
 		unmap_mft_record(base_ni);
-	ni->runlist.rl = NULL;
 
 	if (err == -EINVAL)
 		err = -EIO;
-- 
2.25.1

