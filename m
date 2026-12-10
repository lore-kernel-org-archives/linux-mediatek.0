Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74D1960A6F63
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 14:05:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lvWOmfYF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MMiXGQvo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VogvSXHF/XAn9VTJaiBRZYkMttd2cFqElN3JT4WjvWk=; b=lvWOmfYFlkCY1t
	qTwKVchAhsh9BVIm5AaNqxfxbSsZj9RO8zg1OkFtfAUHSCZccnRDA4Ufb8KjuU/BJpRu5kEXm46gA
	eH90wKpGcIKCSXm3eTN3q8anSEOBk0uaEpnJg0nWVf0HiTnEKRpT87bpVwVY+gj/OvF/XiMn89bwT
	neOpwrNjfzwxgE78NyA0HBH+LSJ9/QpfE+Iw5HL2DJazrmclLzxPe2/uGxducAOQOXkzzXeb+JBHd
	nGFJxQrUxsFxDqZ6OL2krHm3EL/ZBiLnGLps+9wdecDxzV8K3WIWsHfKvLL+m7io2plzYSpKLnnzL
	fs43i4cgnTKK+X0S5xTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbelY-0000000FODE-3bT4;
	Thu, 10 Dec 2026 14:05:00 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbelS-0000000FNvp-0YZr
	for linux-mediatek@lists.infradead.org;
	Thu, 10 Dec 2026 14:04:58 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so6845195e9.3
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 06:04:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796911492; x=1797516292; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VogvSXHF/XAn9VTJaiBRZYkMttd2cFqElN3JT4WjvWk=;
        b=MMiXGQvoLPyt/RxaS2QtaCfY4UquFZOKcCCln+1vHRimt9eK4EtvyjsLCS5EV3fwIq
         eAxoifxTaS4t6hjPU9qk/S2Ok2G7l/Rti/wrNTYRt6WsxSl3zc0Zb+MLNqIoBNxUpQ73
         5nHwyBFQH58mv2w6OqseXbJI6H1FyPiM8+6nfSD0dh03Cu8OOHPEgVzU9oZcI4Fw8nkM
         ZxWxPC9FjUbAFe59LOy6O9QAQcYHXb5h6YfI65KdRMjBwcnsUhr5TWDOn+0ZRQJLTdlJ
         aJJsuUrLDA8QpuBX8nbnpDZsk2L9aDS334lR4di4d8IuuOLveYGt4l4Qp7vWE3wvNPjv
         Wc8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911492; x=1797516292;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VogvSXHF/XAn9VTJaiBRZYkMttd2cFqElN3JT4WjvWk=;
        b=PyUHvHMlYDNOoHRlI73yGfsUsI9vhXZ9kQS0k19OD03/cTVWOGrjXTAm3ecnJhhDQ5
         1YxX+gVxZ+L0NRsLLfxofDJC9DdG23rC3lmhA+GPqKXmjGNw+Qd5gwzO3mqLZBwAvB7E
         cv/vOg6kkou3Vocfx6OvdMyO7hy3HaVnWuHa+Ryw6QVnmFI0wL4W+oga0azujaAo4Hdc
         IzkUhQWY0eoecHyZj6U1/OFlnmoYHGrhKRjl4I9C3Oh00Iz5QTCSiLiaK7IFbO0uh998
         oMDWpfXbWO2IczOVS/nRmSwG92IleeEMTKAyeB/E0P4VGOr9+oTYgiQ/WCmeM5DBzxYf
         /mlA==
X-Forwarded-Encrypted: i=1; AL+hErFSe64DBaPBoKRnBUVYSymgJHFnPQlyORAyuLwWONHlgEaDe/ehTH425OCluSEFDb6aPxubl1QLoD9BEs29pQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z93+ZtNI4e31JSKszt9U4lv3CH8uxnYnRdt1YcJt3dlUqKkKOZU
	36UsniM7L3KayVgQcDfKe7quF8J8c+4AubF03w9d0RT8U0/ZmNSCNWfz
X-Gm-Gg: AZFdTZfWn0XI0YkuKgrutj9RXuu58a3eRZ6Oc32U3hl+9trkFiJducHK89jthiF3Hxb
	vzDfrg11oKSEH1WtVuCn790yBeDmlDopcnO7eRg3OGfuM/VE+7p8jPsdA+/pp23E2olUyVfnTjn
	eHWv3XKgcJkux4h1HoKnxkb1D6aBktRMfXjPpDy3YwTIRGEIIjfBKu4EKlL41Q0hH1m641kvdgp
	HLqwxsj5SGqejHkj0ysfCKKqZIPuwNr52oebQsqoJ8aJ+2c9qNB0qkrEeoZkuilOix10ECbri5X
	/1MCFLFdWMvKgMMgb+yj4HLtdX5DuVO3Enlf/+xF3wzcLIAwXa8NSUH0F8nhCfhfUk7j7ffOj+A
	MuNnTDF7gqsAa0N4X3XnuF1UZjEeiggy3zbgrzDsIS8+7sCGQur1giNo//d00NhBCVj+p4cf/66
	Kde+klepSIsz7FYKREmedL7EsX6hmBm0vJu6ibk8Trv6Utzh3bekQt9fSBTs5JvanKUD57WoYn0
	L5LR6hNc4GOn0nF7d1/E5VFFBIdo4K+xaQ33jOKFZ/E2OW0kAuqKcv3QVu3l0wPWK8uwyE2dmAP
	nYJVQXj/BtmpNdcvosrMETmjg2Wzjzv5fab4nPC3eTbLObs8lOwbKbu1O7n61ycS8glmq3n42Cj
	JXUDsyM310vxrJtozuk7pq2QUXS85nao7ig==
X-Received: by 2002:a05:600c:4f0e:b0:4bb:d8fc:22f7 with SMTP id 5b1f17b1804b1-4bc0eccb793mr147575505e9.4.1796911491752;
        Thu, 10 Dec 2026 06:04:51 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c75sm54045965e9.3.2026.12.10.06.04.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:04:51 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
Date: Thu, 10 Dec 2026 15:04:24 +0100
Subject: [PATCH net-next v26 07/15] net: sfp: support deferred module
 insertion
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-phylink-generic-pcs-v26-7-5d6de3c16e33@gmail.com>
References: <20261210-phylink-generic-pcs-v26-0-5d6de3c16e33@gmail.com>
In-Reply-To: <20261210-phylink-generic-pcs-v26-0-5d6de3c16e33@gmail.com>
To: Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lorenzo Bianconi <lorenzo@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Christian Marangi <ansuelsmth@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=6105; i=ansuelsmth@gmail.com;
 h=from:subject:message-id; bh=P8Dsks4jwstkF3QlpSmTsfvnoZkvCmRdLksZE3iaIb8=;
 b=owEBbQGS/pANAwAKAawAHQmtv+rXAcsmYgBrGrFwCwrkwwsbg15MUkAXEUERF0zCSWs8aCgo6
 PmNeHbN0s6JATMEAAEKAB0WIQRFut3qnX9bUYK8uLmsAB0Jrb/q1wUCaxqxcAAKCRCsAB0Jrb/q
 13rjB/4kwfKAR1zC9jMNTwk8+o7mg+6xvvcd3aK+uszT4Mz49KGn2Is/Eq65iyMpx3A01GwtfYr
 gMwQznjV/UZpE86ftLmGqpFtOBKtgr6LL9jgQ6unGiV5CxyY3R2RMrep1EI81OKKtgf8agvMfW7
 FzZ3TU3cgcE+r7HF3krsxol9k1K2CFHohBQbRy7BsAVvnyBtWjLNWke4aje/2Q4e+i6kty7zbZm
 Fq6nxEQqR7cJMU776+pphC7ljwdQIoHDAL3FOqeV76KAWzYgU9qAfggt/NIrKP+tjH9Y+5Wo496
 xiVm3e7qtxcAk8DH3QQkjVaOrQtNDq81tFSp6STd/Df2a60O
X-Developer-Key: i=ansuelsmth@gmail.com; a=openpgp;
 fpr=45BADDEA9D7F5B5182BCB8B9AC001D09ADBFEAD7
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_060454_272700_C4DF3865 
X-CRM114-Status: GOOD (  22.30  )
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

Add support for deferring SFP module insertion when the upstream
device needs a dependency that is not yet available. If module_insert()
returns -EAGAIN, keep the module in SFP_MOD_WAITDEV with its transmitter
disabled. Other insertion errors still move the module to SFP_MOD_ERROR.

Add sfp_upstream_retry_module() to let the upstream retry insertion
once the dependency becomes available. A successful retry continues
through the normal module power and link startup sequence.

This is needed by phylink when an optical SFP is inserted before the
PCS provider for its host interface registers.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/phy/sfp-bus.c | 16 ++++++++++++++++
 drivers/net/phy/sfp.c     | 17 +++++++++++++++++
 drivers/net/phy/sfp.h     |  1 +
 include/linux/sfp.h       | 10 ++++++++--
 4 files changed, 42 insertions(+), 2 deletions(-)

diff --git a/drivers/net/phy/sfp-bus.c b/drivers/net/phy/sfp-bus.c
index 8679d27bf1ba..66ac02f91bc0 100644
--- a/drivers/net/phy/sfp-bus.c
+++ b/drivers/net/phy/sfp-bus.c
@@ -563,6 +563,22 @@ void sfp_upstream_stop(struct sfp_bus *bus)
 }
 EXPORT_SYMBOL_GPL(sfp_upstream_stop);
 
+/**
+ * sfp_upstream_retry_module() - Retry deferred module insertion
+ * @bus: a pointer to the &struct sfp_bus for the module
+ *
+ * Ask the socket to retry insertion of a module whose upstream
+ * module_insert() callback returned -EAGAIN. Call with RTNL held.
+ */
+void sfp_upstream_retry_module(struct sfp_bus *bus)
+{
+	ASSERT_RTNL();
+
+	if (bus->registered && bus->socket_ops->retry_module)
+		bus->socket_ops->retry_module(bus->sfp);
+}
+EXPORT_SYMBOL_GPL(sfp_upstream_retry_module);
+
 static void sfp_upstream_clear(struct sfp_bus *bus)
 {
 	bus->upstream_ops = NULL;
diff --git a/drivers/net/phy/sfp.c b/drivers/net/phy/sfp.c
index 915156743701..e5ddd62318bf 100644
--- a/drivers/net/phy/sfp.c
+++ b/drivers/net/phy/sfp.c
@@ -43,6 +43,7 @@ enum {
 	SFP_E_DEV_DETACH,
 	SFP_E_DEV_DOWN,
 	SFP_E_DEV_UP,
+	SFP_E_UPSTREAM_RETRY,
 	SFP_E_TX_FAULT,
 	SFP_E_TX_CLEAR,
 	SFP_E_LOS_HIGH,
@@ -111,6 +112,7 @@ static const char * const event_strings[] = {
 	[SFP_E_DEV_DETACH] = "dev_detach",
 	[SFP_E_DEV_DOWN] = "dev_down",
 	[SFP_E_DEV_UP] = "dev_up",
+	[SFP_E_UPSTREAM_RETRY] = "upstream_retry",
 	[SFP_E_TX_FAULT] = "tx_fault",
 	[SFP_E_TX_CLEAR] = "tx_clear",
 	[SFP_E_LOS_HIGH] = "los_high",
@@ -2823,6 +2825,10 @@ static void sfp_sm_module(struct sfp *sfp, unsigned int event)
 		sfp_sm_mod_next(sfp, SFP_MOD_WAITDEV, 0);
 		fallthrough;
 	case SFP_MOD_WAITDEV:
+		if (event != SFP_E_TIMEOUT && event != SFP_E_DEV_ATTACH &&
+		    event != SFP_E_UPSTREAM_RETRY)
+			break;
+
 		/* Ensure that the device is attached before proceeding */
 		if (sfp->sm_dev_state < SFP_DEV_DOWN)
 			break;
@@ -2830,6 +2836,8 @@ static void sfp_sm_module(struct sfp *sfp, unsigned int event)
 		/* Report the module insertion to the upstream device */
 		err = sfp_module_insert(sfp->sfp_bus, &sfp->id,
 					sfp->quirk);
+		if (err == -EAGAIN)
+			break;
 		if (err < 0) {
 			sfp_sm_mod_next(sfp, SFP_MOD_ERROR, 0);
 			break;
@@ -3091,6 +3099,14 @@ static void sfp_stop(struct sfp *sfp)
 	sfp_sm_event(sfp, SFP_E_DEV_DOWN);
 }
 
+static void sfp_retry_module(struct sfp *sfp)
+{
+	mutex_lock(&sfp->sm_mutex);
+	if (sfp->sm_mod_state == SFP_MOD_WAITDEV)
+		__sfp_sm_event(sfp, SFP_E_UPSTREAM_RETRY);
+	mutex_unlock(&sfp->sm_mutex);
+}
+
 static void sfp_set_signal_rate(struct sfp *sfp, unsigned int rate_kbd)
 {
 	unsigned int set;
@@ -3189,6 +3205,7 @@ static const struct sfp_socket_ops sfp_module_ops = {
 	.detach = sfp_detach,
 	.start = sfp_start,
 	.stop = sfp_stop,
+	.retry_module = sfp_retry_module,
 	.set_signal_rate = sfp_set_signal_rate,
 	.module_info = sfp_module_info,
 	.module_eeprom = sfp_module_eeprom,
diff --git a/drivers/net/phy/sfp.h b/drivers/net/phy/sfp.h
index 19fe29d844a1..de0b89f6fbca 100644
--- a/drivers/net/phy/sfp.h
+++ b/drivers/net/phy/sfp.h
@@ -20,6 +20,7 @@ struct sfp_socket_ops {
 	void (*detach)(struct sfp *sfp);
 	void (*start)(struct sfp *sfp);
 	void (*stop)(struct sfp *sfp);
+	void (*retry_module)(struct sfp *sfp);
 	void (*set_signal_rate)(struct sfp *sfp, unsigned int rate_kbd);
 	int (*module_info)(struct sfp *sfp, struct ethtool_modinfo *modinfo);
 	int (*module_eeprom)(struct sfp *sfp, struct ethtool_eeprom *ee,
diff --git a/include/linux/sfp.h b/include/linux/sfp.h
index 5c71945a5e4d..7fd4ebf1c74f 100644
--- a/include/linux/sfp.h
+++ b/include/linux/sfp.h
@@ -550,8 +550,9 @@ struct sfp_module_caps {
  * @detach: called when the sfp socket driver is unbound from the upstream
  *   (mandatory).
  * @module_insert: called after a module has been detected to determine
- *   whether the module is supported for the upstream device.
- * @module_remove: called after the module has been removed.
+ *   whether the module is supported for the upstream device. Return
+ *   -EAGAIN to defer insertion until sfp_upstream_retry_module() is called.
+ * @module_remove: called after a successfully inserted module is removed.
  * @module_start: called after the PHY probe step
  * @module_stop: called before the PHY is removed
  * @link_down: called when the link is non-operational for whatever
@@ -588,6 +589,7 @@ int sfp_get_module_eeprom_by_page(struct sfp_bus *bus,
 				  struct netlink_ext_ack *extack);
 void sfp_upstream_start(struct sfp_bus *bus);
 void sfp_upstream_stop(struct sfp_bus *bus);
+void sfp_upstream_retry_module(struct sfp_bus *bus);
 void sfp_upstream_set_signal_rate(struct sfp_bus *bus, unsigned int rate_kbd);
 void sfp_bus_put(struct sfp_bus *bus);
 struct sfp_bus *sfp_bus_find_fwnode(const struct fwnode_handle *fwnode);
@@ -635,6 +637,10 @@ static inline void sfp_upstream_stop(struct sfp_bus *bus)
 {
 }
 
+static inline void sfp_upstream_retry_module(struct sfp_bus *bus)
+{
+}
+
 static inline void sfp_upstream_set_signal_rate(struct sfp_bus *bus,
 						unsigned int rate_kbd)
 {

-- 
2.55.0


