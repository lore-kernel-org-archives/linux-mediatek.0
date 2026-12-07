Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35A9B60A2621
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 01:36:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BRW98+DE;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V+H8eSlx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From:Reply-To:
	Cc:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=k6pUM3LWhHWfbVEbZBq6AG7JXaf1E/QiRc28CRVro3w=; b=BRW98+DEC7CCfM
	bWNq4nM+YPgIo6Q7mNKTjMAIXWeuSJ3qo6YN6+Efi7ZWBU4ZPI9qjCCy2EVItZSquPLyNHWO+Fbzh
	4DXKBaf4Swr0m43HiP0+/A2BZmiBmLmQb5fvxM3qhhoRJN2WLUz/9fXQ33su25d4h6x0yyNDZxCvi
	8ccUf//QvnTgZdIIGPXs1lLx1ri81PRk03b3lZ4Vq3YuhoHaO4FJGNNHkIMJQ4BhF/U7UDlI++zeP
	/i0AOhrJei3hDKD64sELixrZWQFpeDLY3r6femTJSGPE4TdLaIco34TBMSClT9PkXI3MUNuA56PiJ
	p87lM8NVTELgjBvSBOJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNeP-00000004L3w-3SdX;
	Mon, 07 Dec 2026 01:36:21 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNeG-00000004KqZ-2Lc9
	for linux-mediatek@lists.infradead.org;
	Mon, 07 Dec 2026 01:36:14 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4a32576da88so1624309f8f.3
        for <linux-mediatek@lists.infradead.org>; Sun, 06 Dec 2026 17:36:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796607371; x=1797212171; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=k6pUM3LWhHWfbVEbZBq6AG7JXaf1E/QiRc28CRVro3w=;
        b=V+H8eSlxGr3llzp8UHEbPh+02hRxbMktyz7q57d/uG+9A7zsU8A4fbtPQgzSljg1C4
         rT0zrvBrWcT/pWSIwFAg5KqhjAN7XmclZr4X8541IEo6dHdU1mgpu6cfgM0y3YZHoGS5
         6rYZBVNi3po0DNxA/2bUp3pNDxSEM8qfgI4pzB02i/YZgRxPLrGhzrT9Ewc81VnXQy4V
         hBqOskETNYp9BOKtatZx3WnM8RYHi6zGkH+yZeciwxr/+J3TRmmB1SLRvh3ShYzvHPhL
         BgNy97kLpJmQB8Lxpt+8TlYKf0vnQJotv0SNIKCL5SfCMyaDKL6ndgDJ+8L8S4IQ5icH
         Lu+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796607371; x=1797212171;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=k6pUM3LWhHWfbVEbZBq6AG7JXaf1E/QiRc28CRVro3w=;
        b=AAQts1pZSrI32osi5h/cCrxTDj+Isgx49kqOl5od9C4LdcIc1JJKv8y0hAAH+qlyDu
         cpUfbC0/sZUgVBJhT7KbMh5zXu4i1Rwb/yKg04mEjYVzExQzU/66r7U5lavMClsZ8LWI
         hIsHakacL7pBvnV4ufRg6E3H9miso8BkIPJy8z6Tb5+UJ0zUwgtrqAAFyufCoeV+Eftc
         4QgQE1nINZc4o95OflluM3z9MIAhlxh8V8OcE10zBNlfu7srmwlHacJHBMWZ/FXTf+AN
         XyH1Zsc3TLNiAIyEgVcwjd/plXpvXo/VvVCpL4LaBrSG/bK4x9hUUgwkyouq+s1JuNMC
         vpPQ==
X-Forwarded-Encrypted: i=1; AL+hErF7hEP/h23Dq6FIenlvNe3bUuQrcTXK+uDriS9fpaxR672x7bHRWV9k1RWoepOBZcZFvpA5IgIEyu+0xIfhgg==@lists.infradead.org
X-Gm-Message-State: AB4q+uFr3CJzfx9Hif/7IoNlBWKLz7unKnj/V9N/NRVIhYzT5ntovOBe
	8yCLpMqEg9YNdmL1sLfaH8JFRYrHBJ/Jaxa7tPq8BMxNLejdyrMTRf9g
X-Gm-Gg: AZFdTZePPD+COa0wO+byGpynFYCvqqRJ9Y0aknNEQatAduVgBLgganTbQlhxra79yrU
	EXEKU7YU729nFl041E4Vb1YrTsdcRo1lLlcSdcZV/THlZfPpltRIdEVOznlMUdfuFS0VyW/yEwS
	ae463H1HU/DVVRZ3QdhnVYwbsnHvwwz/hiK/HG7WjFin78S/k0t7KRfcRQdoPcsUUktRn/3KjBT
	md9fIylQvzSaE6fp5cnrMGiNX6IsKlLDCXsjvRyl4PyE8q3Igv2bBOBsORFoFi3USUH0R8idTcD
	sE3Yea9768t3wQ30+tr32ukzc/wUx8uysMPm/YZ64qhdNYcPKwXZlV1Ha/s+543JZIh98VwPxhc
	ur5LRKZsFeK1ruHukS3KjK+Kig6PSShVPgcymoFqVxcmMw1hueV6awH+KQ56pUOD2P3ES2a6fnx
	7wbVQPQT3tCfGCbStazTTwH+ySCazmWjZrd8/ZqsgJPlzmWWXLoH9jhL48eYA1RTGnq58FWWig3
	zCUI8vtXHzHTRuTxzeLkTkdQXBnUWqDRjaljdqn7JtJ4YLsR8L5feZIxftz+jdNzrFL/CeW67Jm
	55ToDC6X6k4kf+drzAZqUW+d206+j1mkiDxMPXEzZp8uAkYkcrGzoKJpQqduBKmglvIm6iu/wMt
	k6NCHznUmtSNMOJHH9g==
X-Received: by 2002:a05:6000:4a01:b0:490:a481:7ac8 with SMTP id ffacd0b85a97d-4d1e8dbcc68mr15103618f8f.29.1796607370684;
        Sun, 06 Dec 2026 17:36:10 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4d1723b8a92sm20367225f8f.19.2026.12.06.17.36.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:36:09 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Qingfang Deng <dqfext@gmail.com>,
	SkyLake Huang <SkyLake.Huang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Joris Vaisvila <joey@tinyisr.com>,
	Ahmed Naseef <naseefkm@gmail.com>,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH net-next v7 3/7] net: phy: add additional helper for PHY package
Date: Mon,  7 Dec 2026 02:35:31 +0100
Message-ID: <20261207013537.329845-4-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207013537.329845-1-ansuelsmth@gmail.com>
References: <20261207013537.329845-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_173612_670180_4756B40A 
X-CRM114-Status: GOOD (  21.90  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add additional MMD helper for modify/set/clear and poll register in
addition of read and write. These additional helper follow the same exact
implementation of the normal PHY helper.

Also add a helper to derive the offset of the passed phydev in the PHY
package from the PHY package base address.

These additional helper limit complex code in the PHY driver that requires
additional operation on the PHY package like specific PHY calibration that
needs to operate on a specific PHY address of the package.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/phy/phy_package.c | 59 ++++++++++++++++++++++++++
 drivers/net/phy/phylib.h      | 78 +++++++++++++++++++++++++++++++++++
 2 files changed, 137 insertions(+)

diff --git a/drivers/net/phy/phy_package.c b/drivers/net/phy/phy_package.c
index 735806c5bea8..6235762d28c0 100644
--- a/drivers/net/phy/phy_package.c
+++ b/drivers/net/phy/phy_package.c
@@ -75,6 +75,21 @@ void phy_package_unlock(struct phy_device *phydev)
 }
 EXPORT_SYMBOL_GPL(phy_package_unlock);
 
+/**
+ * phy_package_offset - get the PHY offset relative to PHY package base addr
+ * @phydev: PHY device that has joined the package
+ *
+ * Returns PHY offset relative to PHY package base address.
+ */
+u8 phy_package_offset(struct phy_device *phydev)
+{
+	struct phy_package_shared *shared = phydev->shared;
+	u8 base_addr = shared->base_addr;
+
+	return phydev->mdio.addr - base_addr;
+}
+EXPORT_SYMBOL_GPL(phy_package_offset);
+
 static int phy_package_address(struct phy_device *phydev,
 			       unsigned int addr_offset)
 {
@@ -179,6 +194,50 @@ int __phy_package_write_mmd(struct phy_device *phydev,
 }
 EXPORT_SYMBOL(__phy_package_write_mmd);
 
+/**
+ * __phy_package_modify_mmd - modify MMD reg relative to PHY package base addr
+ * @phydev: The phy_device struct
+ * @addr_offset: The offset to be added to PHY package base_addr
+ * @devad: The MMD to write to
+ * @regnum: The register on the MMD to write
+ * @mask: bit mask of bits to clear
+ * @set: new value of bits set in mask to write to @regnum
+ *
+ * Convenience helper for modifying a register of an MMD on a given PHY
+ * using the PHY package base address. The base address is added to
+ * the addr_offset value.
+ *
+ * Same calling rules as for __phy_modify_mmd();
+ *
+ * NOTE: It's assumed that the entire PHY package is either C22 or C45.
+ */
+int __phy_package_modify_mmd(struct phy_device *phydev,
+			     unsigned int addr_offset, int devad,
+			     u32 regnum, u16 mask, u16 set)
+{
+	int addr = phy_package_address(phydev, addr_offset);
+	int new, ret;
+
+	if (addr < 0)
+		return addr;
+
+	if (regnum > (u16)~0 || devad > 32)
+		return -EINVAL;
+
+	ret = __phy_package_read_mmd(phydev, addr_offset, devad, regnum);
+	if (ret < 0)
+		return ret;
+
+	new = (ret & ~mask) | set;
+	if (new == ret)
+		return 0;
+
+	ret = __phy_package_write_mmd(phydev, addr_offset, devad, regnum, new);
+
+	return ret < 0 ? ret : 0;
+}
+EXPORT_SYMBOL(__phy_package_modify_mmd);
+
 static bool __phy_package_set_once(struct phy_device *phydev, unsigned int b)
 {
 	struct phy_package_shared *shared = phydev->shared;
diff --git a/drivers/net/phy/phylib.h b/drivers/net/phy/phylib.h
index c6e26ac6b28f..1abfe367cde4 100644
--- a/drivers/net/phy/phylib.h
+++ b/drivers/net/phy/phylib.h
@@ -12,8 +12,10 @@ struct mii_bus;
 
 struct device_node *phy_package_get_node(struct phy_device *phydev);
 void *phy_package_get_priv(struct phy_device *phydev);
+
 void phy_package_lock(struct phy_device *phydev);
 void phy_package_unlock(struct phy_device *phydev);
+u8 phy_package_offset(struct phy_device *phydev);
 int __phy_package_read(struct phy_device *phydev, unsigned int addr_offset,
 		       u32 regnum);
 int __phy_package_write(struct phy_device *phydev, unsigned int addr_offset,
@@ -24,6 +26,82 @@ int __phy_package_read_mmd(struct phy_device *phydev,
 int __phy_package_write_mmd(struct phy_device *phydev,
 			    unsigned int addr_offset, int devad,
 			    u32 regnum, u16 val);
+int __phy_package_modify_mmd(struct phy_device *phydev,
+			     unsigned int addr_offset, int devad,
+			     u32 regnum, u16 mask, u16 set);
+
+/**
+ * __phy_package_set_bits_mmd - Convenience function for setting bits in a register
+ * on MMD relative to PHY package base addr
+ * @phydev: the phy_device struct
+ * @addr_offset: the offset to be added to PHY package base_addr
+ * @devad: the MMD containing register to modify
+ * @regnum: register number to modify
+ * @val: bits to set
+ *
+ * Same calling rules as for __phy_package_modify_mmd();
+ */
+static inline int __phy_package_set_bits_mmd(struct phy_device *phydev,
+					     unsigned int addr_offset, int devad,
+					     u32 regnum, u16 val)
+{
+	return __phy_package_modify_mmd(phydev, addr_offset, devad, regnum, 0, val);
+}
+
+/**
+ * __phy_package_clear_bits_mmd - Convenience function for clearing bits in a register
+ * on MMD relative to PHY package base addr
+ * @phydev: the phy_device struct
+ * @addr_offset: the offset to be added to PHY package base_addr
+ * @devad: the MMD containing register to modify
+ * @regnum: register number to modify
+ * @val: bits to clear
+ *
+ * Same calling rules as for __phy_package_modify_mmd();
+ */
+static inline int __phy_package_clear_bits_mmd(struct phy_device *phydev,
+					       unsigned int addr_offset, int devad,
+					       u32 regnum, u16 val)
+{
+	return __phy_package_modify_mmd(phydev, addr_offset, devad, regnum, val, 0);
+}
+
+/**
+ * __phy_package_read_mmd_poll_timeout - Periodically poll a PHY register relative
+ *                                       to PHY package until a condition is met
+ *                                       or a timeout occurs
+ *
+ * @phydev: The phy_device struct
+ * @addr_offset: The offset to be added to PHY package base_addr
+ * @devaddr: The MMD to read from
+ * @regnum: The register on the MMD to read
+ * @val: Variable to read the register into
+ * @cond: Break condition (usually involving @val)
+ * @sleep_us: Maximum time to sleep between reads in us (0 tight-loops). Please
+ *            read usleep_range() function description for details and
+ *            limitations.
+ * @timeout_us: Timeout in us, 0 means never timeout
+ * @sleep_before_read: if it is true, sleep @sleep_us before read.
+ *
+ * Returns: 0 on success and -ETIMEDOUT upon a timeout. In either
+ * case, the last read value at @args is stored in @val. Must not
+ * be called from atomic context if sleep_us or timeout_us are used.
+ */
+#define __phy_package_read_mmd_poll_timeout(phydev, addr_offset, devaddr, regnum, val, \
+					    cond, sleep_us, timeout_us, sleep_before_read) \
+({ \
+	int __ret, __val; \
+	__ret = read_poll_timeout(__val = __phy_package_read_mmd, val, \
+				  __val < 0 || (cond), \
+				  sleep_us, timeout_us, sleep_before_read, \
+				  phydev, addr_offset, devaddr, regnum); \
+	if (__val < 0) \
+		__ret = __val; \
+	if (__ret) \
+		phydev_err(phydev, "%s failed: %d\n", __func__, __ret); \
+	__ret; \
+})
+
 bool phy_package_init_once(struct phy_device *phydev);
 bool phy_package_probe_once(struct phy_device *phydev);
 int phy_package_join(struct phy_device *phydev, int base_addr, size_t priv_size);
-- 
2.55.0


