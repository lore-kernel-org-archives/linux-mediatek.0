Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66B34606A31A
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 01:49:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=COiNI3nH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wpgVWkCb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Yki2k61oLwNcJz4lBKmS8CRDbSDtliD+xqjiXJ7ujQU=; b=COiNI3nHccRyOk
	hUEg1Y7TK/T6Cf1sdOrG19VERRQAFHhbe0rPZy9HEY+2Y3JSPypgPX/ixLfLYpGg17AUXvT2kruoZ
	N4w0aLXp4oTM+SM45hmVuwVTYSJ1DAbl3wnhdHgznJ2HXKYHGoQxC+s+d7nxicFqhPnbHkI+nDfGa
	1ZdrMlZ0RPlS870uOw9yW8YKEFVR4+zgVwHCBUJ/9hFXSQAO71vxHoLgr7pg3RuVG/nUq0MB0kh1j
	H8/+BEuDwzCiUlQZUpCFk32i/6m/QHCsZbLbjaBD2yBtUiGsOiMdOrmxB7irh+FhM618KCNL7K3Id
	gOHyWAuX2J/yTLrzJRsg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbplf-0000000H2pM-0WSp;
	Fri, 11 Dec 2026 01:49:51 +0000
Received: from mail-dl1-x122a.google.com ([2607:f8b0:4864:20::122a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbplc-0000000H2mu-0vdM
	for linux-mediatek@lists.infradead.org;
	Fri, 11 Dec 2026 01:49:50 +0000
Received: by mail-dl1-x122a.google.com with SMTP id a92af1059eb24-1a3c08d6928so210070c88.0
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 17:49:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953787; x=1797558587; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yki2k61oLwNcJz4lBKmS8CRDbSDtliD+xqjiXJ7ujQU=;
        b=wpgVWkCbnhkLe/wADNeQpe+/NakpsxSCN8TFcq1GB6EBBwndeCqN0VFM+iVuO/QWJN
         iT5iVqIYF4rKxhHjX1IK7Mg8yVW6xBwnup7R7loJDBYk0XYZNCKSxeDz+0SH0o8tHddy
         y3wcUJEwj4Utuw0gLVoQxPZEe4U0sJzJZKIdb4Id3yFvOCZlGA5R0CWMA6NHTmx2WYrQ
         iymVPMT2og0eqO10CNR0uxp60/GNswg2R483tRfUfSCNqd1EVCcfxPh3zwFe7Qd1jO8Y
         RqhdzRroGNwaKxRMNke7CT16sMi9H5j8JYOfeap1Y7AAlbRM0k04GEbP+/mH1ErsjVl5
         d4vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953787; x=1797558587;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Yki2k61oLwNcJz4lBKmS8CRDbSDtliD+xqjiXJ7ujQU=;
        b=d5cqnj5Tf64VYYkBdP0Wknz/Ud2+pYgWrmrBWNVJnFF/q0atrxj8EvTZw0xtFNRxKL
         YBSY7F1tejX/HeURodNa2ptNleNl0Q+BTWZVOHlZZgHY9ZbJgAFQtmlSMhXphgFovm2t
         Gb0EGuxsjEBnAu8fQv4CHvjpX1wF6TdRqSwRuHz3iB3qqcfHhEXbNhAOHXa13O5tbXY4
         wKRzti/rnZQPIkRyhxEaTlCtwqZ/FxzaTTxG4no3wIX49PZgCxp39NYhnX8E7ih6NAO6
         m3GjFyVMdx8gC/puF2rxjJYEAEh2pGTM5rkvocxl2CcQ7JJ5m/0vqk+SZB1r+KG+mf7t
         zLyw==
X-Forwarded-Encrypted: i=1; AL+hErFdxSDlbzSVWk46HGl0jpfzbi4KpWxAVVl+p87Pm393/rJcrlAE2a02UCO84o85d9Ge26sF5CqfbRw+9235DA==@lists.infradead.org
X-Gm-Message-State: APuU4Z9yl6BHtOhjhOp/ZO4aAEfxo7DbVeOeU5zyZ5wbQqe8oF95SWjx
	5DJPGK+WhraK3+gP9j5xf4zDpRTBxiaqR48bdySzpHlInBi2M070rJ1u
X-Gm-Gg: AZFdTZf4p7gXqXXvV0FzRHI9kxYc7fo1pJSBdt/4+qW94+ItMcsDiK8eYUWHxWSAcUG
	M4NaL6zqYTzs3dPBBLIUkGF40ZNEcfL6BkNvhDA689vnob8THLh0uyRt1Bn8ZR2k3J2RFRNODb8
	xOF6pLUF5bBubQRgNgiH1KMKUAwldN5HM5klZzR1ZQYfvqVfdPbS3DBe0Tq05uFFNxuXpfmPaTt
	IUaMoX91flAKw313ZTKc8vXLKMxXTXVdGhKdZOVYfyjR0lZMSGEe9XwnRP50VnBxude2a1MZom9
	mqX5ytjmzn81hpZKkBmDvhfE/mUrqsyfdw3R+IF8KNQvc4zoKyqoJhyyMGBfcFqHvVWaM3oEtb1
	PaIposctBZung0U19iw9SRlHHMGggtdhjcZEjTuSEiUzNxW0qpK+5JUHh/KSFJbnYwS8nn4znp1
	wF8rgopprjuK7hHTboHMw+3S2UfAmsRtqr4PeIy/lYK3Ntq06wLuBSsoNI+HK/nkTAvBYE+a9fQ
	sIYKj77Wqnz2lmRbGaoKghg23X4rpzXoHEjA/0e3xovSHfJpiMfPkpXcrfxJQOEY5YSSA5Gv9cW
	hHvlB9fCUCk6DWti5H68w5dadatTyn3k8j0k
X-Received: by 2002:a05:701b:418b:20b0:1b5:d171:ef99 with SMTP id a92af1059eb24-1b614e50421mr1161611c88.27.1796953787159;
        Thu, 10 Dec 2026 17:49:47 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618bef6fcsm428363c88.5.2026.12.10.17.49.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:49:46 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH wireless 2/2] wifi: mt76: mt7996: bound TXFREE MSDU processing by header count
Date: Thu, 10 Dec 2026 17:49:37 -0800
Message-ID: <20261211014937.2958293-3-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211014937.2958293-1-yyh94306@gmail.com>
References: <20261211014937.2958293-1-yyh94306@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_174948_816768_7D67C02E 
X-CRM114-Status: GOOD (  10.59  )
X-Spam-Score: -1.9 (-)
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mt7996_mac_tx_free() unpacks up to two 15-bit MSDU IDs per 32-bit word
but only checks count < total in the outer loop. When a complete final
word contains an odd remaining count and a non-sentinel upper halfword,
the inner loop can process and release one extra live TX token beyond
the header's total count.

Check count < total in the inner loop as well.

Fixes: 98686cd21624 ("wifi: mt76: mt7996: add driver for MediaTek Wi-Fi 7 (802.11be) devices")
Cc: stable@vger.kernel.org
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 mt7996/mac.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
index 2e855a90..f99f74de 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
@@ -1521,7 +1521,7 @@ next:
 			continue;
 		}
 
-		for (i = 0; i < 2; i++) {
+		for (i = 0; i < 2 && count < total; i++) {
 			msdu = (info >> (15 * i)) & MT_TXFREE_INFO_MSDU_ID;
 			if (msdu == MT_TXFREE_INFO_MSDU_ID)
 				continue;
-- 
2.43.0


