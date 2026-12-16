Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24E0A606A31F
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 06:58:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ePJQem9P;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FljY1KwP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From:Reply-To:
	Cc:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MyBLBGHONiN06l4Fp4IoYwQYv/hXboAZ0s1oha6VRrw=; b=ePJQem9PqYFfmV
	F8F+fc2p/04q0RLtOLJVGxhsGaxCSMFx9FA6m68X6e6mZntsUVfUgfnINl9j7atf/+docnGNF65Vn
	pExbk2IhS2RPZlgeVT2Wvmp4qlO2WiGk2JhAHtX8uo7eVZimj3Opb255hKYS8zDm3NHUBxhS9oDGa
	LNej6do/uYecw81sN9GpYo2BpK5Ua+zFzNiHRfe8+MXv/gSW/YqN2l3yjO7E4SU/QUT7clIR90GLy
	Uh/9vBQ24yxfBJbfMl8MneByzRo0/AJ7UciYdi8jjBmkARFJaiqn+0KTLZPuO3xt8UBJ2bREuyLnl
	WxmkQg5GkRWhFTKS7SNg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdiyL-0000000CldE-3e9X;
	Wed, 16 Dec 2026 06:58:45 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdiy6-0000000ClP5-10rZ
	for linux-mediatek@lists.infradead.org;
	Wed, 16 Dec 2026 06:58:34 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so13969845e9.2
        for <linux-mediatek@lists.infradead.org>; Tue, 15 Dec 2026 22:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797404308; x=1798009108; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MyBLBGHONiN06l4Fp4IoYwQYv/hXboAZ0s1oha6VRrw=;
        b=FljY1KwPJu1M9LK284ilzHEdcMge//XRqdiNxQMSmyRpK++B5LIrzIx6vsZkQTw/YE
         p+KakR2yOjuTKLGrYNDfMtAliYRPGudOvxYT0rRWKe882VYuvDj50nHkboj+qiELj1AN
         qkmNQTUkut2GdBGKNQvUOYgCoYvp6qqUXkzc2soo/2ZYKwD9AOQLVgt81nMSqCnzHwZK
         wWBXWStZ1+AknZLtLb5hM2U7aZaLfCvkqMo3THLKyvFQO2FFcl/cImFsQqERby6nuGnp
         zekILYk6MGepKHZRVX5oxlIimtHsk+SRLSYc1LtrVmqY5b+3o5VDEL1DlBF6m8bUFXhf
         9GoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797404308; x=1798009108;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=MyBLBGHONiN06l4Fp4IoYwQYv/hXboAZ0s1oha6VRrw=;
        b=uJt51eWPBJkQI9ZQyOiYrrHL8hq9LiejF4TTGMSukSoSfmYEPbEgv6MEROkzmIJN1P
         VvNe9XZSv2s+IBoikEJKLZsiK+GvThy0TaGIVoR8T7BMHKdEIEAOYN80uyzPWRvy27/5
         Tt9wy0Gee4LoqL4yH9M6cbemMZqg+p38gx5HR7qn2Kp3vS1/HvA7fu4crueOUiPhs+NR
         tUXH3t5UUy3F0Y5ku/Fazl/fViJnBiXrtpyRn9qDPK+OE7aaeys1gNgiJJqieQz5JCzL
         BVgceOds2o/5MtIcJV3fPq0oT7kk12eAyfNB3APDMjDDvdLH8ZUpuVXeKDTBkxAaihub
         bbHQ==
X-Forwarded-Encrypted: i=1; AL+hErGgvRx+kR3+96Spr1ixjZMZZ5YFqBEBB0s9JsgIfIW2Vd07LNxMwxm9Ej/2ZhLq1YPRFCHayBnH2PYcqdhy7Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uEDbOadDKlB1+pC7Zgrz9LBiDEJdXaYlr0X4xg6Xxt2dmiyL6Ln
	jM1Mc7sBN8ZSAtdKvgwuRyy+UuNPIxg+/BQsj01x0sxSXmEeiRmHO8xW
X-Gm-Gg: AZFdTZe0iDbPFP28fZbQAIFgsttw6PInNqHOxPt/l8fKrmO9AxTYu2Nuk5nPPWzB+4+
	3VBUmnO1JkHfNzxJxmfBkxJ5J0Y4txGXiBN2oEvBXsiQ2axfTeBGZ5Ar51gkSYWZsHvFiJJLdHB
	nC0QJhRB3HRLI9PJICvqtO1BIlnKwq6ElRZrEBB8Ho06AKAeLV+LvOqhXP39HGC3XmKSW2w9bE7
	XZZko667A6OreFhdPa9ynUUjIcRN2Rn9leU9H//DXPiDu+JkF5uLGH7lQxNtlGuQ1IQp2RWHshf
	Z6Dj2f4WgYei29Y+aotpK+wL2UaXYuRplNzYNz4aPi8FQ/P2qwc4XKrWPpcJ1rTvYma8r2kGGMP
	ujUFlVlR/eWEB0KwOVUqhCely3xGFtecP9TPNcbsXabMozkB881bUemaqH5DtiUvHv0699gA1fE
	hmi+dYu4pgkN9FGyrUKmSPQEv6giRn7cRT9L7m7sNVxaEJmxY1Tqeg86ay5QcOfmvEKCo6RAa1z
	uJ+bEO4CTnCFwR4eH/JsF2MdadGfAB+VWIghW+to79MEWnbYFrP3VBaP59Lqpg4lOXUQT1SlT0P
	60pvq3xdbEwzXjaL9yR+XInvroMbmAaeH1zM6WI6i3AjcW/ZQfKRVKdg9px/DGhTixc7RF3IIyZ
	j53/TTfB4+Y0bQVI+oxXu3h61lnBsn/OD/fXiq2qnuMXr0JUP+2fBYus=
X-Received: by 2002:a05:600c:5250:b0:4bc:3509:a3b8 with SMTP id 5b1f17b1804b1-4bd936bde90mr22997005e9.22.1797404308209;
        Tue, 15 Dec 2026 22:58:28 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm177643475e9.15.2026.12.15.22.58.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:58:27 -0800 (PST)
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
Subject: [PATCH net-next v8 3/7] net: phy: add additional helper for PHY package
Date: Wed, 16 Dec 2026 07:58:07 +0100
Message-ID: <20261216065812.1788737-4-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216065812.1788737-1-ansuelsmth@gmail.com>
References: <20261216065812.1788737-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_225830_435767_BE1C4A90 
X-CRM114-Status: GOOD (  23.19  )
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
 drivers/net/phy/phy_package.c | 61 ++++++++++++++++++++++++++
 drivers/net/phy/phylib.h      | 82 +++++++++++++++++++++++++++++++++++
 2 files changed, 143 insertions(+)

diff --git a/drivers/net/phy/phy_package.c b/drivers/net/phy/phy_package.c
index 735806c5bea8..d97e636ee85f 100644
--- a/drivers/net/phy/phy_package.c
+++ b/drivers/net/phy/phy_package.c
@@ -75,6 +75,21 @@ void phy_package_unlock(struct phy_device *phydev)
 }
 EXPORT_SYMBOL_GPL(phy_package_unlock);
 
+/**
+ * phy_package_offset - get the PHY offset relative to PHY package base addr
+ * @phydev: PHY device that has joined the package
+ *
+ * Return: PHY offset relative to the PHY package base address.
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
@@ -179,6 +194,52 @@ int __phy_package_write_mmd(struct phy_device *phydev,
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
+ *
+ * Return: 0 on success or a negative error code on failure.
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
index c6e26ac6b28f..73c28183003f 100644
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
@@ -24,6 +26,86 @@ int __phy_package_read_mmd(struct phy_device *phydev,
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
+ *
+ * Return: 0 on success or a negative error code on failure.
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
+ *
+ * Return: 0 on success or a negative error code on failure.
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


