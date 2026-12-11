Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF4AB606A325
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 01:05:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O9+7LQJM;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cjgau0/n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=D+z526xZk8WkcERjOQU4RjC1FpKKv6pItXlae20clOM=; b=O9+7LQJM627mla
	nvd6pkPvS87fU4T7UVOcigBO8Z1v3Py4zycmwOY5LWLHBUMidD9aGV/9RnQqmRkFMMQZeauhNlEDt
	3IuobVmyB8RGbbhOs3Cx5Dx03qTU5W5rXAL6T5nf3wzIP5qKrvF3cfg040do3hEnrS5nVCgUymZBD
	ob3qKSRVlXw0ZCNw1Voc6eRm59ujwTIIX2mZMImf1zD9aFEBpdlZKXGA2xnhsM5xQFuRvSvSSD2Xo
	IoCinh/FS55Ghz/iwVxg16J/GttMlQaZvTI8dt7ty/NETC8ld82K7+Q5O3qBNEdeSrv2glo2EWOEw
	SZJTYgETa1XhL0Tm4a5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbp4w-0000000Gy4e-17wo;
	Fri, 11 Dec 2026 01:05:42 +0000
Received: from mail-pl1-x62d.google.com ([2607:f8b0:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbp4c-0000000Gxip-46TP
	for linux-mediatek@lists.infradead.org;
	Fri, 11 Dec 2026 01:05:25 +0000
Received: by mail-pl1-x62d.google.com with SMTP id d9443c01a7336-2f1d18fbb98so2312965ad.3
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 17:05:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796951122; x=1797555922; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D+z526xZk8WkcERjOQU4RjC1FpKKv6pItXlae20clOM=;
        b=Cjgau0/nKZrc7eBbRXuSM/+agfua460VLMHKLgX2EdWeK0zIa7qJLHdspu88v4b2+Q
         auTJRI48LVC1+o7lwziJC0PxHbcsuyv04dd5yH9mUCjLUSxTNFAC2vipeefsegNHZ026
         LcUinJk9PM7EgxTfw91v8kN0n9EJxAVm8H0oOkVsppwE1BfskuFgmVebcwOJKwgul4T+
         xxFO6W6sFvjxu7R1SmPgKi9dOIy6NJ7Mf92ocqkxdasA29zwBn/SVEjNB7c+8iCbFSts
         mZv8WdnuKd2BC0w8xN2tDkxsR/pJg6WmIGjWSyeS1tagdmO8necwEapTFhhNYcL6LDQf
         zxYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951122; x=1797555922;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D+z526xZk8WkcERjOQU4RjC1FpKKv6pItXlae20clOM=;
        b=TSYJ8fUPh5sybfxEq6adsTWOvrztwYqsPXh1R0TVHLSrQwrPAWZ/+X+dNtWNieZeX9
         z8Q3hUZ/wFajfLnGzn2OidSBIG6uIQnC38JPZvCJasnqlvSEOA/J+9bnhZwBsoTmd3Pp
         1rHs+4u/MTyKcsAvmLQDMb47kVRnwg0rpQ/gulHq4SkNNGjG7IjjcDYW2TdU34dwfdEo
         onQ3mke3Ug/hzvPp+YD3YYtkkS2acmINzIuKC1itNTp+OIuzGpbDCvnUFNRAp2ahBaS6
         nHEBNmMvZenVuig9k7YXOSoTV8deELu30b3bYM/T0jeETnqnal2sFYVDoLtvPpeRTPRL
         hmmw==
X-Forwarded-Encrypted: i=1; AL+hErG/xdIoTFexMauwON8F/Fuho2cGhSjeEqqt13Ocq/pLkUmzW0oTSEd/UqVRWJwMUB2N2+pAkMe4a3MHiEklEw==@lists.infradead.org
X-Gm-Message-State: AB4q+uGkBNEgCEthnbrzCPaWkc2sciIDf8TMvPb/qDo0MJD1i17wtM+k
	ajZlMFPggGlS32ORGHNKx4plQpIPQR4uQLoR6gE/J85EbhG0CyeUA2jB
X-Gm-Gg: AZFdTZd/EtgODDYxXQ+zjH6s2lTEq2jooC1tqeqYJ+M7b6V3mm2Z7N7YxZCZ8uc3Uin
	KlXgfLgrKXl7plXGOgk4PMuWIteTNVWoEVn5lEKV3zPWOEiK80oJR15+KmG+E9psoBC4eJMCxKM
	gjw2zANl07VgYsDGHDI6pkgZuZgFQnBOO/zuDqfWS2UD/cd24kkwtqRQEwceXntoPIVWdXaqhbV
	HkzzjLCmbr1P9bfGLn21fGc2cmsMWdKbZCgc1/eWU+/cpR8KBixdyhV2sVUzXZW3D1laaFlS6WH
	F2l2f0pEvdjO4x3e8r0tiau0NJqHL2x/K1LqOtZEyi3COUo9cMDLGqkcbwjGoeojyYRNjGeP0gU
	PjOc8+5HHLV9/IbrUtccoR4LENLwQDJqGryW+gRO/1FA9/qQB1cNQZsHxHRGYtgXKLg5NBEXC1H
	Zf1tFybGIHGJNgWxLbNrveB9YGu4fFoN09kfpvfClzLihp8DUwURGMmsquhiRTnuN+MwhAibMiJ
	Uye+AMOVPy1W7XprmtA2j9lPJLldc4l1hzyGjO5RYoGBIo31aYENqkZg4jmw7OM06x15b8UbCfz
	gT/cOg63zbdIFIHHc9HZaCgtl5lCJMnyMIcO0q5Mbc/t8HVhNxmcQJsXmD7g50Yx2HCJ25J6xXs
	Ns/D7fZdF28JqB3BKGvu3s9GJ6VDwxrzkIb8eTF3AHye4Qr+/CR7vaKgULyTqJcq3/pjMXV6ce4
	CuH4xEarbhC2DicxZFcemDJeIyKhxz3O0+mT79SA==
X-Received: by 2002:a17:90b:4a03:b0:3b4:9a2:9a2f with SMTP id 98e67ed59e1d1-3b8ba6d7c40mr811618a91.14.1796951121959;
        Thu, 10 Dec 2026 17:05:21 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195ca9578sm331872a12.23.2026.12.10.17.05.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:05:21 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Kalle Valo <kvalo@kernel.org>,
	Stanislaw Gruszka <sgruszka@redhat.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH mt76-fixes v2 8/8] wifi: mt76: mt76x2u: release the ROM patch semaphore on every exit
Date: Thu, 10 Dec 2026 17:05:05 -0800
Message-ID: <20261211010505.625785-9-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211010505.625785-1-rosenp@gmail.com>
References: <20261211010505.625785-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_170523_875087_60419826 
X-CRM114-Status: GOOD (  16.50  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On parts other than the MT7612U, mt76x2u_mcu_load_rom_patch() takes
hardware semaphore 3 before checking whether the ROM patch is already
applied. When it is, the function returns without releasing the
semaphore, and so it does when the firmware request fails. The
semaphore survives a warm reboot, so on the next probe the poll for it
times out and the probe fails:

  mt76x2u 2-1:1.2: could not get hardware semaphore for ROM PATCH
  mt76x2u: probe of 2-1:1.2 failed with error -110

This matches the report: the first boot applies the patch, the first
reboot finds it applied and leaks the semaphore, and every later boot
fails until a power cycle.

Leave through the label that releases the semaphore, as the PCIe
version in mt76x2/pci_mcu.c does.

Only build-tested: on the MT7612U the semaphore is not taken.

Fixes: ee676cd5017c ("mt76: add driver code for MT76x2u based devices")
Link: https://github.com/openwrt/mt76/issues/471
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt76x2/usb_mcu.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x2/usb_mcu.c b/drivers/net/wireless/mediatek/mt76/mt76x2/usb_mcu.c
index 9102be1803b7..ceb8896a53a2 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x2/usb_mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x2/usb_mcu.c
@@ -59,8 +59,8 @@ static int mt76x2u_mcu_load_rom_patch(struct mt76x02_dev *dev)
 	bool rom_protect = !is_mt7612(dev);
 	struct mt76x02_patch_header *hdr;
 	u32 val, patch_mask, patch_reg;
-	const struct firmware *fw;
-	int err;
+	const struct firmware *fw = NULL;
+	int err = 0;
 
 	if (rom_protect &&
 	    !mt76_poll_msec(dev, MT_MCU_SEMAPHORE_03, 1, 1, 600)) {
@@ -79,12 +79,12 @@ static int mt76x2u_mcu_load_rom_patch(struct mt76x02_dev *dev)
 
 	if (rom_protect && (mt76_rr(dev, patch_reg) & patch_mask)) {
 		dev_info(dev->mt76.dev, "ROM patch already applied\n");
-		return 0;
+		goto out;
 	}
 
 	err = request_firmware(&fw, MT7662_ROM_PATCH, dev->mt76.dev);
 	if (err < 0)
-		return err;
+		goto out;
 
 	if (!fw || !fw->data || fw->size <= sizeof(*hdr)) {
 		dev_err(dev->mt76.dev, "failed to load firmware\n");
-- 
2.56.1


