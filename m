Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D86D3606A6AA
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 14:04:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zNwRTknK;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=na98Ripp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=t9C4WIqPt8VidAs+OiDlPue58KyvcVv4OLvblgmwfq8=; b=zNwRTknKguxTf6
	yh4jAfJ0mFUM+66xT7ZSq0yH1uVyZ4cwlMEQE1Mr4wVQQRmnQAMzqGkMM1qaQ/tYLTszbrqt+4pZ1
	NYFEzQ5iqSsp6mqOnc9Hbsx090T9jSgA/StRCDiwsxOVoaQmURt3Sm3Yn0y+sx7oqmhhe56PPqCiD
	B28scVcMWlDP89OVnzjrCMTAIUeJK+evKUUDieS53lF2D+bLW+3/HtRQZEzzbEYp8jXCWq1td7DGD
	9g4hTWTEFDX1W6GOAJ2fmfTrl73RlEKwxtYWnxsTD+N/UzsfNXeDcEkk4wa27rtdu92++0sGe2S5W
	VAfKmgAHQ+KVVpscSSeA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbelR-0000000FNxR-0RUF;
	Thu, 10 Dec 2026 14:04:53 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbelM-0000000FNot-0xoB
	for linux-mediatek@lists.infradead.org;
	Thu, 10 Dec 2026 14:04:49 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-48dee593f18so550239f8f.3
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 06:04:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796911486; x=1797516286; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t9C4WIqPt8VidAs+OiDlPue58KyvcVv4OLvblgmwfq8=;
        b=na98RippVSSxpGxhJrHppcpKzEAYdnp6h4Nt+oAfJI7FAWFqL5pgR1fMjFj2RSgbNv
         r3aBk9RgV4KpsRlMf39GV2sTOXu0LzgJT+meZ+H+Kmk4ertmik+WdPJmi5GaUu0yuHNx
         yKbkQoOSAmfidJhtvWnSgp2+EPY/uUxqu8VKCdckLpnxIOQ0STipkljcDKC9GJypZ7QU
         /6e/74G+2Ghw0WvH+L8ADRyTMCtyhvWYmmZk3Xa5kXt+iKZk0vXpniHWGXqBdN7XnS46
         OaX+zy8GY7IEr2gUvkPhneKkOr0lD+c6uesGxkWTd36N9/fiaTBnpOC1s/ofwavSLeW3
         fOIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911486; x=1797516286;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t9C4WIqPt8VidAs+OiDlPue58KyvcVv4OLvblgmwfq8=;
        b=tPNaPdk5AohxAxBO1ReslycqLcotViZPSPLunNuMJ0+jBY0HQg0w23IFnM0Fgc5qkk
         cIK5tYw9QCxxKxt7qZzlH6QXPMlfE9/tc/TGrx0bCO5EKjbII6+Avu7vlrZH4QsyNPwk
         Xv2A7TNz4ZadFM8JcBdj2ZfJmFyO6pj0vm77JlwZS1qTryaNGK+C0pE1KHXORMFR2iI3
         2MT2+azTz1RVOWarkjTTwRtC+Ibgxy7Vq5FD9tG1vDBY8W3Q8lQIhA+U8HbjPVRBvIl7
         f0nv+lq6vLxfaZ2/tB0FqTH7u+syfnH/+schrIbIMQjOO0E88787XqZS7DZH/wJdsP4H
         6+8Q==
X-Forwarded-Encrypted: i=1; AL+hErGPlhsMmkAOPyLCcRl7ryBOVeRrOrKTViquuZSAinvQZxWLRp8Mt9ljFrFuyNrl0hjXdAgXf6xhZ8UTK78czg==@lists.infradead.org
X-Gm-Message-State: APuU4Z+MggPnJiUcgb37l75X7SZcwUw8Orw1YgaEH2XKeyDrPg/+haj5
	sqFRs8/vL1blYEfrdsSCjFS67c5b6/qeEgpOKUTnjTKJFN8Rk/JG1HEe
X-Gm-Gg: AZFdTZdmKhhovkRYy0w6x+XiwMte4h59Eko4zdVcU7M7ZZIysEwkZxmfJxvlVjxdkkT
	3XrIpDZZKTyOpUY4zc/Vj/NKq7ZWAnR7WvOmilFt1SELnVFVjBi0FBwanq0e4BwB4KFepFmZL6l
	iy8J2xwPB8Jo6tvnkhWO08gEoEh0BINTcOT7QwQ866JkRsYS1OKFGa2c/LXsXWfgtloJHpAtbZ6
	lz2GH7Tg8n97rVSAXwAC67Y8CRZedZw6J9qzA95gxMuKloh7M8JkrGSQGYUTjNOroHvp4ZwNYVZ
	ICQI68mw/Sc94lV26yDDRwlrerDgpMBWsPS1ANA/mBeoyDg0A44VpQaxfo9eZKW+AvlZXBtaHUZ
	4oZjy2wHQoCyuHb6aygwt7uLj6oEDlaUZBIw16rv2Q2aGqZaoDAdA6oaZe3dQ1vY6x5LhMVz5GS
	5X+j4dEyUPjf5Gi90oR5Smz12LPYfVAva6CavZTYEMyw1ADlVIHFlOZoOtMWi7bzMFk7WbpeZhi
	MtBTpRm6IMiYxNGZXLtWNxbNjGT7GwsUKiRd+zwEopH37aeyCdoRMoxaS+TKXzCjFstjOeDYLcM
	tAZLbVkeMmktE1dPOrx1QJz0ugZWmuhTxtCl1g0DMtZxWavUYQNt5khYMRYhqF793zW5W+kNH5D
	v4ekddh8v2wwFy1xF3TnHFKXnHbiV+vmtcg==
X-Received: by 2002:a05:600c:6304:b0:4bb:6a2d:b438 with SMTP id 5b1f17b1804b1-4bc0ec703e8mr126993845e9.0.1796911486004;
        Thu, 10 Dec 2026 06:04:46 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c75sm54045965e9.3.2026.12.10.06.04.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:04:45 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
Date: Thu, 10 Dec 2026 15:04:21 +0100
Subject: [PATCH net-next v26 04/15] net: pcs: implement Firmware node
 support for PCS driver
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-phylink-generic-pcs-v26-4-5d6de3c16e33@gmail.com>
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
 Christian Marangi <ansuelsmth@gmail.com>, 
 Daniel Golle <daniel@makrotopia.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=17001; i=ansuelsmth@gmail.com;
 h=from:subject:message-id; bh=K/trU9uyZP8CJWNLnPYeahbvxkVz73jDvzvgj4UMao4=;
 b=owEBbQGS/pANAwAKAawAHQmtv+rXAcsmYgBrGrFwybcfmbEMr1hTJwClHzR/rXRef+rbmrW3L
 B0HOWDIV5SJATMEAAEKAB0WIQRFut3qnX9bUYK8uLmsAB0Jrb/q1wUCaxqxcAAKCRCsAB0Jrb/q
 1/wFB/4hGFnlm34Dn1tVa0DTLthLWSj6Pufc+7Eh8b+vgvEAt7A3ppxfd60SmqiYd53ikIGVgzy
 rmSRSTDYnXzrkySBLO2g/pVlaZl11YPA25GYM05LCNhx5CY/Ov+uXX/zbueN+bKpQxQBzBCjrWF
 J2zO4c36qodg7F3vwCgYF1bFHoeLxdABxsjV0evSQPEJ9eORkRRt2KMRF9Hwr/FzPlV2l12i308
 EsAsQuE5a5lyBB/XMuHaLIJiBbIS5LUqq772qDhqhnfy03ZTvfDvK2X4IyJF7hjdjTxQD0bBXVz
 Rn9xfhBr262ysiJP+6FZYLDnasoEeuoSgXi8R8mvtbam7Rg0
X-Developer-Key: i=ansuelsmth@gmail.com; a=openpgp;
 fpr=45BADDEA9D7F5B5182BCB8B9AC001D09ADBFEAD7
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_060448_434572_D6FA1139 
X-CRM114-Status: GOOD (  25.33  )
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

Implement the foundation of firmware node support for PCS drivers.

To support this, implement a simple provider API where a PCS driver can
expose multiple PCS with a fwnode_xlate callback.

The PCS driver calls fwnode_pcs_add_provider() and passes the firmware node
pointer, an xlate function and context data. The xlate function returns the
appropriate PCS for the firmware reference and its #pcs-cells arguments. It
must return the same preallocated PCS for a given reference and arguments,
and the PCS must remain valid until the provider is removed.

This registers the provider in a global list so that consumers can access
its PCS. The first successful lookup associates the PCS with its provider.

The consumer uses fwnode_pcs_get() to get the actual PCS by passing the
consumer's firmware node pointer and the index in the "pcs-handle"
property. The lookup returns -ENODEV if no provider supplies a PCS for that
reference.

For a simple implementation where #pcs-cells is 0 and the PCS driver
exposes a single PCS, the xlate function fwnode_pcs_simple_xlate() is
provided.

For an advanced implementation, a custom xlate function is required.

On removal, the PCS driver calls fwnode_pcs_del_provider() to remove an
unmanaged provider from the provider list and clear its association with
its PCS.

A devm variant, devm_fwnode_pcs_add_provider(), is provided to automate the
release procedure.

Generic functions fwnode_phylink_pcs_count() and fwnode_phylink_pcs_parse()
are provided for MAC drivers that declare PCS in DT or ACPI.

Function fwnode_phylink_pcs_count() parses the "pcs-handle" property and
returns the number of PCS references in the passed firmware node,
regardless of whether the corresponding PCS are available.

Function fwnode_phylink_pcs_parse() parses up to num_pcs entries in the
"pcs-handle" property, fills the passed available_pcs array with the PCS it
finds and returns the number stored. It skips lookups that return -ENODEV,
stops at -ENOENT and propagates other lookup errors. It returns -ENODEV if
the "pcs-handle" property is absent.

Co-developed-by: Daniel Golle <daniel@makrotopia.org>
Signed-off-by: Daniel Golle <daniel@makrotopia.org>
Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/pcs/Kconfig          |   6 +
 drivers/net/pcs/Makefile         |   1 +
 drivers/net/pcs/pcs.c            | 282 +++++++++++++++++++++++++++++++++++++++
 include/linux/pcs/pcs-provider.h |  76 +++++++++++
 include/linux/pcs/pcs.h          |  76 +++++++++++
 include/linux/phylink.h          |   3 +
 6 files changed, 444 insertions(+)

diff --git a/drivers/net/pcs/Kconfig b/drivers/net/pcs/Kconfig
index 108d47257bee..3d4d81c8e098 100644
--- a/drivers/net/pcs/Kconfig
+++ b/drivers/net/pcs/Kconfig
@@ -5,6 +5,12 @@
 
 menu "PCS device drivers"
 
+config FWNODE_PCS
+	bool "PCS Firmware Node"
+	depends on ACPI || OF || COMPILE_TEST
+	help
+	  Firmware node PCS accessors
+
 config PCS_XPCS
 	tristate "Synopsys DesignWare Ethernet XPCS"
 	select PHYLINK
diff --git a/drivers/net/pcs/Makefile b/drivers/net/pcs/Makefile
index f9f6cf2578d7..53ba1d560f69 100644
--- a/drivers/net/pcs/Makefile
+++ b/drivers/net/pcs/Makefile
@@ -3,6 +3,7 @@
 
 pcs_xpcs-$(CONFIG_PCS_XPCS)	:= pcs-xpcs.o pcs-xpcs-nxp.o pcs-xpcs-wx.o
 
+obj-$(CONFIG_FWNODE_PCS)	+= pcs.o
 obj-$(CONFIG_PCS_XPCS)		+= pcs_xpcs.o
 obj-$(CONFIG_PCS_XPCS_PLATFORM) += pcs-xpcs-plat.o
 obj-$(CONFIG_PCS_XPCS_ROCKCHIP) += pcs-xpcs-rk.o
diff --git a/drivers/net/pcs/pcs.c b/drivers/net/pcs/pcs.c
new file mode 100644
index 000000000000..9300f482f650
--- /dev/null
+++ b/drivers/net/pcs/pcs.c
@@ -0,0 +1,282 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+
+#include <linux/mutex.h>
+#include <linux/property.h>
+#include <linux/phylink.h>
+#include <linux/pcs/pcs.h>
+#include <linux/pcs/pcs-provider.h>
+
+MODULE_DESCRIPTION("PCS library");
+MODULE_AUTHOR("Christian Marangi <ansuelsmth@gmail.com>");
+MODULE_LICENSE("GPL");
+
+struct fwnode_pcs_provider {
+	struct list_head link;
+	struct list_head pcss;
+
+	struct fwnode_handle *fwnode;
+	struct phylink_pcs *(*fwnode_xlate)(struct fwnode_reference_args *pcsspec,
+					    void *data);
+
+	void *data;
+};
+
+static LIST_HEAD(fwnode_pcs_providers);
+static DEFINE_MUTEX(fwnode_pcs_mutex);
+
+struct phylink_pcs *fwnode_pcs_simple_xlate(struct fwnode_reference_args *pcsspec,
+					    void *data)
+{
+	return data;
+}
+EXPORT_SYMBOL_GPL(fwnode_pcs_simple_xlate);
+
+struct fwnode_pcs_provider *
+fwnode_pcs_add_provider(struct fwnode_handle *fwnode,
+			struct phylink_pcs *(*fwnode_xlate)(struct fwnode_reference_args *pcsspec,
+							    void *data),
+			void *data)
+{
+	struct fwnode_pcs_provider *pp;
+
+	if (!fwnode)
+		return ERR_PTR(-EINVAL);
+
+	pp = kzalloc_obj(*pp);
+	if (!pp)
+		return ERR_PTR(-ENOMEM);
+
+	pp->fwnode = fwnode_handle_get(fwnode);
+	pp->data = data;
+	pp->fwnode_xlate = fwnode_xlate;
+	INIT_LIST_HEAD(&pp->pcss);
+
+	mutex_lock(&fwnode_pcs_mutex);
+
+	list_add(&pp->link, &fwnode_pcs_providers);
+	fwnode_dev_initialized(fwnode, true);
+
+	mutex_unlock(&fwnode_pcs_mutex);
+
+	pr_debug("Added pcs provider from %pfwf\n", fwnode);
+
+	return pp;
+}
+EXPORT_SYMBOL_GPL(fwnode_pcs_add_provider);
+
+static void fwnode_pcs_free_provider(struct fwnode_pcs_provider *pp)
+{
+	struct phylink_pcs *pcs, *tmp;
+
+	mutex_lock(&fwnode_pcs_mutex);
+	list_for_each_entry_safe(pcs, tmp, &pp->pcss, provider_list) {
+		list_del(&pcs->provider_list);
+		pcs->provider = NULL;
+	}
+	mutex_unlock(&fwnode_pcs_mutex);
+
+	fwnode_handle_put(pp->fwnode);
+	kfree(pp);
+}
+
+void fwnode_pcs_del_provider(struct fwnode_pcs_provider *pp)
+{
+	if (IS_ERR_OR_NULL(pp))
+		return;
+
+	mutex_lock(&fwnode_pcs_mutex);
+
+	list_del(&pp->link);
+	fwnode_dev_initialized(pp->fwnode, false);
+
+	mutex_unlock(&fwnode_pcs_mutex);
+
+	fwnode_pcs_free_provider(pp);
+}
+EXPORT_SYMBOL_GPL(fwnode_pcs_del_provider);
+
+static void devm_fwnode_pcs_del(struct device *dev, void *res)
+{
+	struct fwnode_pcs_provider *pp = *(struct fwnode_pcs_provider **)res;
+
+	fwnode_pcs_del_provider(pp);
+}
+
+struct fwnode_pcs_provider *
+devm_fwnode_pcs_add_provider(struct device *dev, struct fwnode_handle *fwnode,
+			     struct phylink_pcs *(*fwnode_xlate)(struct fwnode_reference_args *pcsspec,
+								 void *data),
+			     void *data)
+{
+	struct fwnode_pcs_provider **ptr, *pp;
+
+	ptr = devres_alloc(devm_fwnode_pcs_del, sizeof(*ptr), GFP_KERNEL);
+	if (!ptr)
+		return ERR_PTR(-ENOMEM);
+
+	pp = fwnode_pcs_add_provider(fwnode, fwnode_xlate, data);
+
+	if (!IS_ERR(pp)) {
+		*ptr = pp;
+		devres_add(dev, ptr);
+	} else {
+		devres_free(ptr);
+	}
+
+	return pp;
+}
+EXPORT_SYMBOL_GPL(devm_fwnode_pcs_add_provider);
+
+static int fwnode_parse_pcsspec(const struct fwnode_handle *fwnode,
+				unsigned int index, const char *name,
+				struct fwnode_reference_args *out_args)
+{
+	if (!fwnode)
+		return -EINVAL;
+
+	if (name) {
+		int ret;
+
+		ret = fwnode_property_match_string(fwnode, "pcs-handle-names",
+						   name);
+		if (ret < 0)
+			return ret;
+
+		index = ret;
+	}
+
+	return fwnode_property_get_reference_args(fwnode, "pcs-handle",
+						  "#pcs-cells", 0, index,
+						  out_args);
+}
+
+static struct phylink_pcs *
+__fwnode_pcs_get_from_pcsspec_provider(struct fwnode_reference_args *pcsspec,
+				       struct fwnode_pcs_provider *provider)
+{
+	struct phylink_pcs *pcs;
+
+	lockdep_assert_held(&fwnode_pcs_mutex);
+
+	if (provider->fwnode != pcsspec->fwnode)
+		return ERR_PTR(-EINVAL);
+
+	pcs = provider->fwnode_xlate(pcsspec, provider->data);
+	if (IS_ERR_OR_NULL(pcs))
+		return pcs;
+
+	/* Track provider ownership on first lookup */
+	if (pcs->provider != provider) {
+		if (pcs->provider)
+			return ERR_PTR(-EBUSY);
+
+		pcs->provider = provider;
+		list_add_tail(&pcs->provider_list, &provider->pcss);
+	}
+
+	return pcs;
+}
+
+static struct phylink_pcs *
+fwnode_pcs_get_from_pcsspec(struct fwnode_reference_args *pcsspec)
+{
+	struct fwnode_pcs_provider *provider;
+	struct phylink_pcs *pcs = NULL;
+
+	if (!pcsspec)
+		return ERR_PTR(-EINVAL);
+
+	mutex_lock(&fwnode_pcs_mutex);
+	list_for_each_entry(provider, &fwnode_pcs_providers, link) {
+		pcs = __fwnode_pcs_get_from_pcsspec_provider(pcsspec, provider);
+		if (!IS_ERR(pcs))
+			break;
+	}
+	mutex_unlock(&fwnode_pcs_mutex);
+
+	return !IS_ERR_OR_NULL(pcs) ? pcs : ERR_PTR(-ENODEV);
+}
+
+static struct phylink_pcs *__fwnode_pcs_get(const struct fwnode_handle *fwnode,
+					    unsigned int index, const char *con_id)
+{
+	struct fwnode_reference_args pcsspec;
+	struct phylink_pcs *pcs;
+	int ret;
+
+	ret = fwnode_parse_pcsspec(fwnode, index, con_id, &pcsspec);
+	if (ret)
+		return ERR_PTR(ret);
+
+	pcs = fwnode_pcs_get_from_pcsspec(&pcsspec);
+	fwnode_handle_put(pcsspec.fwnode);
+
+	return pcs;
+}
+
+struct phylink_pcs *fwnode_pcs_get(const struct fwnode_handle *fwnode, unsigned int index)
+{
+	return __fwnode_pcs_get(fwnode, index, NULL);
+}
+EXPORT_SYMBOL_GPL(fwnode_pcs_get);
+
+int fwnode_phylink_pcs_count(struct fwnode_handle *fwnode)
+{
+	struct fwnode_reference_args out_args;
+	unsigned int index = 0;
+	int ret;
+
+	while (true) {
+		ret = fwnode_property_get_reference_args(fwnode, "pcs-handle",
+							 "#pcs-cells", 0, index,
+							 &out_args);
+		/* -ENOENT indicates the end of the list */
+		if (ret == -ENOENT)
+			break;
+
+		if (ret)
+			return ret;
+
+		fwnode_handle_put(out_args.fwnode);
+		index++;
+	}
+
+	return index;
+}
+EXPORT_SYMBOL_GPL(fwnode_phylink_pcs_count);
+
+int fwnode_phylink_pcs_parse(struct fwnode_handle *fwnode,
+			     struct phylink_pcs **available_pcs,
+			     unsigned int num_pcs)
+{
+	unsigned int i, found = 0;
+
+	if (!available_pcs)
+		return -EINVAL;
+
+	if (!fwnode_property_present(fwnode, "pcs-handle"))
+		return -ENODEV;
+
+	for (i = 0; i < num_pcs; i++) {
+		struct phylink_pcs *pcs;
+
+		pcs = fwnode_pcs_get(fwnode, i);
+		if (IS_ERR(pcs)) {
+			/* Exit early if no PCS remain */
+			if (PTR_ERR(pcs) == -ENOENT)
+				break;
+
+			/* Skip references that did not resolve to a PCS */
+			if (PTR_ERR(pcs) == -ENODEV)
+				continue;
+
+			return PTR_ERR(pcs);
+		}
+
+		available_pcs[found] = pcs;
+		found++;
+	}
+
+	return found;
+}
+EXPORT_SYMBOL_GPL(fwnode_phylink_pcs_parse);
diff --git a/include/linux/pcs/pcs-provider.h b/include/linux/pcs/pcs-provider.h
new file mode 100644
index 000000000000..0cd587209260
--- /dev/null
+++ b/include/linux/pcs/pcs-provider.h
@@ -0,0 +1,76 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+#ifndef __LINUX_PCS_PROVIDER_H
+#define __LINUX_PCS_PROVIDER_H
+
+#include <linux/device.h>
+#include <linux/fwnode.h>
+#include <linux/phylink.h>
+
+struct fwnode_pcs_provider;
+
+/**
+ * fwnode_pcs_simple_xlate - Simple xlate function to retrieve PCS
+ * @pcsspec: reference arguments
+ * @data: Context data (assumed assigned to the single PCS)
+ *
+ * Returns: the PCS pointed by data.
+ */
+struct phylink_pcs *fwnode_pcs_simple_xlate(struct fwnode_reference_args *pcsspec,
+					    void *data);
+
+/**
+ * fwnode_pcs_add_provider - Registers a new PCS provider
+ * @fwnode: Firmware node
+ * @fwnode_xlate: xlate function to retrieve the PCS
+ * @data: Context data
+ *
+ * Register and add a new PCS provider to the global providers list
+ * for the firmware node. The relevant PCS from the PCS provider
+ * is retrieved from the passed fwnode_xlate function.
+ *
+ * The xlate function MUST return a pointer to an existing, already-allocated
+ * struct phylink_pcs and MUST NOT dynamically allocate a new PCS.
+ * The same PCS object must be returned for a given firmware reference and args,
+ * as PCS pointer identity is used to associate PCS objects with their provider.
+ * A PCS object belongs to one provider and must remain valid until that
+ * provider is removed.
+ *
+ * Returns: A pointer to the registered PCS provider on success, or
+ * an ERR_PTR() encoded error code on failure.
+ */
+struct fwnode_pcs_provider *
+fwnode_pcs_add_provider(struct fwnode_handle *fwnode,
+			struct phylink_pcs *(*fwnode_xlate)(struct fwnode_reference_args *pcsspec,
+							    void *data),
+			void *data);
+
+/**
+ * fwnode_pcs_del_provider - Removes a PCS provider
+ * @pp: PCS provider returned by fwnode_pcs_add_provider()
+ */
+void fwnode_pcs_del_provider(struct fwnode_pcs_provider *pp);
+
+/**
+ * devm_fwnode_pcs_add_provider - Registers a new PCS provider
+ * @dev: Device of the PCS provider
+ * @fwnode: Firmware node
+ * @fwnode_xlate: xlate function to retrieve the PCS
+ * @data: Context data
+ *
+ * Register and add a new PCS provider to the global providers list
+ * for the firmware node. The relevant PCS from the PCS provider
+ * is retrieved from the passed fwnode_xlate function. While at that, it
+ * also associates the device with the PCS provider using devres.
+ * On driver detach, release function is invoked on the devres data,
+ * then, devres data is freed.
+ *
+ * Returns: A pointer to the registered PCS provider on success, or
+ * an ERR_PTR() encoded error code on failure.
+ */
+struct fwnode_pcs_provider *
+devm_fwnode_pcs_add_provider(struct device *dev, struct fwnode_handle *fwnode,
+			     struct phylink_pcs *(*fwnode_xlate)(struct fwnode_reference_args *pcsspec,
+								 void *data),
+			     void *data);
+
+#endif /* __LINUX_PCS_PROVIDER_H */
diff --git a/include/linux/pcs/pcs.h b/include/linux/pcs/pcs.h
new file mode 100644
index 000000000000..2c21472247ea
--- /dev/null
+++ b/include/linux/pcs/pcs.h
@@ -0,0 +1,76 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+#ifndef __LINUX_PCS_H
+#define __LINUX_PCS_H
+
+#include <cerrno>
+#include <linux/phylink.h>
+
+#if IS_ENABLED(CONFIG_FWNODE_PCS)
+/**
+ * fwnode_pcs_get - Retrieves a PCS from a firmware node
+ * @fwnode: firmware node
+ * @index: index fwnode PCS handle in firmware node
+ *
+ * Get a PCS from the firmware node at index.
+ *
+ * Returns: A pointer to the PCS on success, or ERR_PTR(-ENODEV) if
+ * no registered provider supplies a PCS for the reference. Provider
+ * translation errors are reported to the caller as -ENODEV. Errors
+ * parsing the firmware reference are returned unchanged.
+ */
+struct phylink_pcs *fwnode_pcs_get(const struct fwnode_handle *fwnode,
+				   unsigned int index);
+
+/**
+ * fwnode_phylink_pcs_count - Count PCS entries described in firmware node
+ * @fwnode: firmware node
+ *
+ * Helper function to count the number of PCS entries referenced by the
+ * "pcs-handle" property in a firmware node.
+ *
+ * Note that this function counts all PCS references in the firmware node,
+ * regardless of whether the corresponding PCS devices are already probed.
+ *
+ * Returns: number of PCS entries described in the firmware node,
+ * or a negative errno on failure.
+ */
+int fwnode_phylink_pcs_count(struct fwnode_handle *fwnode);
+
+/**
+ * fwnode_phylink_pcs_parse - Parse available PCS from firmware node
+ * @fwnode: firmware node
+ * @available_pcs: pointer to preallocated array of PCS
+ * @num_pcs: maximum number of PCS entries to scan
+ *
+ * Helper function that parses PCS references from the "pcs-handle"
+ * property of a firmware node and fills @available_pcs with PCS that are
+ * currently available up to @num_pcs.
+ *
+ * References for which fwnode_pcs_get() returns -ENODEV are skipped.
+ *
+ * Returns: number of PCS stored in @available_pcs, or negative error code.
+ */
+int fwnode_phylink_pcs_parse(struct fwnode_handle *fwnode,
+			     struct phylink_pcs **available_pcs,
+			     unsigned int num_pcs);
+#else
+static inline struct phylink_pcs *fwnode_pcs_get(const struct fwnode_handle *fwnode,
+						 unsigned int index)
+{
+	return ERR_PTR(-ENOENT);
+}
+
+static inline int fwnode_phylink_pcs_count(struct fwnode_handle *fwnode)
+{
+	return -ENOENT;
+}
+
+static inline int fwnode_phylink_pcs_parse(struct fwnode_handle *fwnode,
+					   struct phylink_pcs **available_pcs,
+					   unsigned int num_pcs)
+{
+	return -EOPNOTSUPP;
+}
+#endif
+
+#endif /* __LINUX_PCS_H */
diff --git a/include/linux/phylink.h b/include/linux/phylink.h
index 87bfd8775808..76edc05ed743 100644
--- a/include/linux/phylink.h
+++ b/include/linux/phylink.h
@@ -10,6 +10,7 @@
 struct device_node;
 struct ethtool_cmd;
 struct fwnode_handle;
+struct fwnode_pcs_provider;
 struct net_device;
 struct phylink;
 struct phylink_pcs;
@@ -517,6 +518,8 @@ struct phylink_pcs {
 
 	/* private: */
 	struct list_head list;
+	struct fwnode_pcs_provider *provider;
+	struct list_head provider_list;
 };
 
 /**

-- 
2.55.0


